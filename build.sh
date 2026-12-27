#!/bin/bash
# Copyright 2026 wainohito. SPDX-License-Identifier: MIT
#
# Builds the RenkuOS image for the Sony VAIO P. In an empty directory that
# contains this checkout as renkuos-vaio-p/, run
#
#   renkuos-vaio-p/build.sh
#
# Needs Linux on amd64 and what building Haiku needs (gcc, g++, flex, bison,
# gawk, nasm, texinfo, autoconf, automake, xorriso, mtools, python3, ...).
set -euo pipefail

BASE=fc1869d04a		# RenkuOS main the patches are made for
HERE="$(cd "$(dirname "$0")" && pwd)"
TOP="$PWD"
JOBS="${JOBS:-$(nproc)}"
export HAIKU_IMAGE_LABEL=RenkuOS PATH="$TOP/buildtools/jam/bin.linuxx86:$PATH"

[ -d renku ] || {
	git clone https://github.com/RenkuOS/Source.git renku
	git -C renku checkout -b vaio-p "$BASE"
	git -C renku am --keep-cr "$HERE"/patches/commits/*.patch
}
[ -d buildtools ] || git clone https://github.com/haiku/buildtools.git
[ -x buildtools/jam/bin.linuxx86/jam ] || make -C buildtools/jam

P="$TOP/vaio-p-packages"
mkdir -p "$P/mozc-qt"
while read -r sum url; do
	case "$sum" in "#"*|"") continue ;; esac
	file="$P/${url##*/}"
	case "$file" in */qt*) file="$P/mozc-qt/${url##*/}" ;; esac
	echo "$sum  $file" | sha256sum -c --status 2>/dev/null && continue
	curl -fL --retry 3 -o "$file" "$url"
	echo "$sum  $file" | sha256sum -c
done < "$HERE/packages.txt"
cp "$HERE"/mozc-qt/* "$P/mozc-qt/"

mkdir -p generated
cd generated
[ -f build/BuildConfig ] || ../renku/configure \
	--cross-tools-source ../buildtools \
	--build-cross-tools x86_gcc2 --build-cross-tools x86 \
	--distro-compatibility default --use-gcc-pipe -j"$JOBS"
jam -q -j"$JOBS" @nightly-anyboot
ls -la "$PWD/haiku-nightly-anyboot.iso"
