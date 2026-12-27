# RenkuOS for VAIO P

Sony VAIO P（VGN-P シリーズ）向けの、32 ビット版（x86_gcc2 ハイブリッド）[RenkuOS](https://github.com/RenkuOS/Source) のインストール用 ISO です。日本語入力（Mozc）と、YouTube を 1080p で再生できるアプリ TubeView が最初から入っています。

VAIO P の Atom Z5xx は 64 ビットモードを持たないため、RenkuOS が配布している x86_64 版は動きません。この ISO は同じソースから 32 ビット版をビルドしたものです。

## ダウンロード
[Releases](https://github.com/wainohito/renkuos-vaio-p/releases) から `renku-vaio-p-20261227.iso` をダウンロードし、2 GB 以上の USB メモリに書き込んでください（USB メモリの中身は消えます）。

    sha256sum -c renku-vaio-p-20261227.iso.sha256
    sudo dd if=renku-vaio-p-20261227.iso of=/dev/sdX bs=4M conv=fsync

USB メモリから起動すると、そのまま試すことも、内蔵ディスクにインストールすることもできます。

## 中身
- **RenkuOS** main（[`fc1869d04a`](https://github.com/RenkuOS/Source/commit/fc1869d04a)、2026-12-27）
- **VAIO P 用パッチ**（[rainygirl/renkuos-sony-vaio-p-patch](https://github.com/rainygirl/renkuos-sony-vaio-p-patch) `3e05d76`）。2 つ目の CPU の起動、USB、無線 LAN、Sony EC（輝度キーと無線スイッチ）、GMA500 のハードウェアカーソル、CPU の周波数制御、Web カメラ、録音などです。
- **TubeView**: YouTube を検索して再生するアプリです。GMA500 の動画デコーダー（MSVDX）とビデオオーバーレイを使うので、1080p の H.264 もなめらかに再生できます。ターミナルの `PoulsboPlayer ファイル名` で、手元の H.264 動画も再生できます。
- **起動設定**（StartupItems）: 自動で起動するものと、いま動いているかを Deskbar の青い電源マークのアイコンから確認・変更します。「環境設定」に入っています。
- **[WhiteGate](https://github.com/wainohito/whitegate)** 0.3.3: アプリが通信しようとしたときに、許可するかを聞くファイアウォールです。開いたときから動きます（自動では起動しません）。
- **日本語入力**: [Mozc 3.35.6354](https://github.com/wainohito/mozc/tree/renkuos-x86_gcc2h)、[TerminalJ+](https://github.com/wainohito/terminalj-plus/tree/x86_gcc2h) 1.0.0-2（カーソル位置で変換できるターミナル）、Noto Sans CJK JP、デスクトップの「Mozc-Qt」フォルダ（Falkon や Dooble などの Qt アプリでも、カーソル位置で変換できるようにするパッケージとインストーラー。Qt のアプリを入れたあとで使ってください）。
- **R Chromium** 114.0.5735.199-38（rainygirl さんの Chromium の 32 ビット版）と、動作に必要なライブラリ。
- **WebPositive** は、GMA500 で動画を再生できる HaikuWebKit 1.9.19-30 を使います。

## TubeView
- 検索欄に言葉か YouTube のアドレスを入れて Enter を押し、一覧から選びます。スペースで一時停止、←→ で移動、F で全画面、Esc で戻ります。
- 動画の取得には [yt-dlp](https://github.com/yt-dlp/yt-dlp) を使います。ISO に入っているので、すぐに使えます。YouTube 側の変更に合わせて、新しい版を自動で取得します。
- 再生には GMA500 が必要です。仮想マシンなどでは、起動はしますが再生できません。

## 時計とタイムゾーン
- ようこそ画面で日本語を選ぶと、タイムゾーンが「アジア/東京」になります。あとで自分で変えた設定は上書きしません。
- ネットワークにつながると、時計が自動で合います。電池切れで時計が大きくずれていても、つながるまで待って合わせます。

## SSH サーバー
**この版から、SSH サーバーは自動では起動しません。** 前の版（2026.11.19、2026.11.19.2）では、最初から動いていました。SSH では鍵を登録した相手しか入れない設定なので、自分で鍵を登録していなければ外からはログインできませんでしたが、知らないうちに待ち受けているのはよくないので止めました。前の版で止めるには、「ネットワーク」の設定の「SSH サーバー」を無効にしてください。

使うときは「起動設定」か「ネットワーク」の設定でオンにし、ログインする側の公開鍵を `/boot/home/config/settings/ssh/authorized_keys` に書いてください（パスワードではログインできません）。動いている間は、「起動設定」のアイコンにオレンジ色の点が出ます。

## WhiteGate
- アプリケーションのメニューから開くと、見張りが始まります。やめるときは「WhiteGate を終了…」を選びます。
- TubeView、R Chromium、WebPositive、pkgman などは、はじめから許可してあります。それ以外のアプリが通信しようとすると、確認の画面が出ます。
- パソコンの起動時から見張るには、「起動設定」か、WhiteGate の「ファイル」メニューで選びます。
- 保護している間は、SSH など外からの接続も、「外からの受け付け」で許可するまで受け付けません。

## 日本語入力
- Command+Space（通常は Alt+Space）で Roman と Mozc を切り替えます。入力モードと設定は Deskbar のアイコンから選べます。
- **Mozc が自動で起動するのは、日本語設定で起動したときだけです。** 言語の設定（ようこそ画面または「ロケール」）が日本語の状態で起動したときだけ、起動時に Mozc が立ち上がります。それ以外の言語では、Mozc に切り替えたときに初めて起動します。ようこそ画面で日本語を選んだ場合は、次に起動したときから自動で立ち上がります。

## 注意
- **電源を入れると何度か再起動することがありますが、正常です。** 2 つ目の CPU が応答しないとき、ブートローダーがわざと再起動してやり直します。詳しくは [元のパッチの README](https://github.com/rainygirl/renkuos-sony-vaio-p-patch#repeated-reboots-at-power-on-are-expected) を見てください。
- **`pkgman update`（HaikuDepot の「更新」）はしないでください。** システムのパッケージがオンラインの版に置き換わり、VAIO P 用の修正が消えて起動しなくなることがあります。更新するには、新しい ISO で入れ直してください。
- **ポインティングスティックの左クリックがおかしいときは、USB マウスを使ってください。** VAIO P では、スティックの左ボタンのスイッチの不具合がよく報告されています。押していないのに押されたままになる、勝手にクリックやドラッグが起きる、クリックしても反応しない（クリック音はする）、といった症状です。検証に使った実機でも起きました。元のドライバでも、ボタンの信号そのものが「押されたまま」で届いていて、ソフトウェアでは直せませんでした。USB マウスなら問題なく使えます。
- WebPositive の Web ページ内の入力欄は、入力メソッドに対応していないため、画面下の小窓で変換します（アドレス欄などはカーソル位置で変換できます）。

## 動作確認
VAIO P の実機 2 台で確認しました。
- VGN-P70H（Atom Z520、Atheros の無線 LAN）: 起動、2 つの CPU、有線・無線 LAN、無線スイッチと輝度キー、TubeView の検索と再生（12 月 23 日の版）
- Atom Z530、Intel の無線 LAN の VAIO P: USB メモリからの起動、2 つの CPU、時計とタイムゾーンの自動設定、有線 LAN（再生しながら 34 MB/s）、TubeView の検索と再生（映像と音）、画面を消す・戻す、R Chromium、起動設定、WhiteGate を動かしたままの TubeView（差し替え前の 20261227 か、その直前の版）

仮想マシン（QEMU）では、日本語でのインストール、時計が 2009 年にずれた状態からの時刻合わせ、Mozc、TerminalJ+、WebPositive、R Chromium、起動設定、WhiteGate を確認しました。

まだ実機で確認していないもの: この版の内蔵ディスクへのインストール、Intel の無線 LAN での通信。

## 変更点
RenkuOS からの変更は `patches/renku-vaio-p.diff` に全部入っています。`patches/commits/` は、それをコミットごとに分けたもので、それぞれに理由を書いています（`git am --keep-cr` で当てられます）。

おもなもの:
- GMA500（poulsbo）: 動画のオーバーレイ（NV12）、画面を消す（DPMS）ときに表示・カーソル・バックライトを消す、ioctl の安全なコピー
- PoulsboPlayer と TubeView の追加
- 2 つ目の CPU の起動で、ブートローダーがスタックの外を読んで止まることがあったのを修正
- 無線 LAN: 物理スイッチがオフの間は探索を止め、オンに戻すとまた使えるように
- 時計: 起動時の時刻合わせを、成功するまでやり直す
- 日本語を選んだときのタイムゾーン、Mozc の自動起動
- 32 ビット版のイメージで、カーネルのデバッグの検査を軽くした（KDEBUG_LEVEL 1）
- SSH サーバーの自動起動をやめ、「起動設定」を追加

有線 LAN（Marvell Yukon）の、通信中にシステムごと止まる問題と速度が出ない問題の修正は、RenkuOS 本体に取り込まれました（[#1825](https://github.com/RenkuOS/Source/pull/1825)、[#1833](https://github.com/RenkuOS/Source/pull/1833)）。

## ビルド
Linux（amd64）で、空のディレクトリにこのリポジトリを置いて `renkuos-vaio-p/build.sh` を実行します。RenkuOS の取得、パッチの適用、`packages.txt` にあるパッケージの取得と SHA-256 の確認、ビルドまでを行います。

## ライセンス
- RenkuOS は MIT（Haiku 由来の部分はそれぞれのライセンス）です。
- VAIO P 用パッチは MIT です（[licenses/vaio-p-patches.LICENSE](licenses/vaio-p-patches.LICENSE)）。
- TubeView と PoulsboPlayer に入っている MSVDX のデコーダーは MIT（[licenses/msvdx.LICENSE](licenses/msvdx.LICENSE)、[licenses/LICENSE-psb_video.txt](licenses/LICENSE-psb_video.txt)）、H.264 の解析部分は Chromium の BSD 3 条項（[licenses/chromium.LICENSE](licenses/chromium.LICENSE)）です。MSVDX のファームウェアは、Intel の再配布ライセンスのパッケージ（msvdx_firmware）に入っています。
- yt-dlp は Unlicense です（同梱の部品の表示は、yt-dlp の中にあります）。
- WhiteGate は MIT です。使っている GLib（LGPL v2.1 以降）と JSON-GLib（LGPL v2.1 以降）は、HaikuPorts のパッケージをそのまま入れています（ソース: [glib 2.90.1](https://gitlab.gnome.org/GNOME/glib/-/archive/2.90.1/glib-2.90.1.tar.gz)、[json-glib 1.10.8](https://download.gnome.org/sources/json-glib/1.10/json-glib-1.10.8.tar.xz)）。
- Mozc は BSD 3 条項、TerminalJ+ は MIT です。Qt 6 / Qt 5 のパッケージは LGPL / GPL で、変更点のパッチはそれぞれのパッケージに入っています。
- このリポジトリの README とスクリプトは MIT です。

## AI について
このイメージとパッチは、人が Claude と一緒に作りました。元の VAIO P パッチの作者の注記を、そのまま引き継ぎます。

> These patches were produced by a human working with Claude. [...] **The Haiku project does not accept AI-assisted contributions, and none of this has been or should be submitted upstream.** It is a personal patch set for one machine, published in that spirit under the same MIT terms as the code it modifies. If you reuse any of it, please carry this notice with it.
