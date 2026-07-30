# my-pict-rhombus

[Rhombus pict](https://docs.racket-lang.org/rhombus-pict/index.html)（**Pict: Functional Pictures**）の公式ドキュメントを、日本語で整理したリポジトリです。

- **実装・整備:** gork  
- **GitHub Wiki:** https://github.com/bluehive/my-pict-rhombus/wiki  
- **原文:** https://docs.racket-lang.org/rhombus-pict/index.html  
- **パッケージ:** `rhombus-pict-lib`（`import: pict open`）

## 内容

Wiki に各章の日本語翻訳（概要・主要 API・コード例）を掲載しています。

| 章 | Wiki |
|----|------|
| 概要 | [Overview](https://github.com/bluehive/my-pict-rhombus/wiki/1-Overview) |
| Pict オブジェクト | [Pict-Objects](https://github.com/bluehive/my-pict-rhombus/wiki/2-Pict-Objects) |
| コンストラクタ | [Pict-Constructors](https://github.com/bluehive/my-pict-rhombus/wiki/3-Pict-Constructors) |
| 結合 | [Pict-Combiners](https://github.com/bluehive/my-pict-rhombus/wiki/4-Pict-Combiners) |
| アニメーション | [Pict-Animators](https://github.com/bluehive/my-pict-rhombus/wiki/5-Pict-Animators) |
| 再構築 | [Pict-Rebuilds](https://github.com/bluehive/my-pict-rhombus/wiki/6-Pict-Rebuilds) |
| ファインダ | [Pict-Finders](https://github.com/bluehive/my-pict-rhombus/wiki/7-Pict-Finders) |
| テキスト | [Pict-Text-Layout](https://github.com/bluehive/my-pict-rhombus/wiki/8-Pict-Text-Layout) |
| 放射状図形 | [Pict-Radial-Shapes](https://github.com/bluehive/my-pict-rhombus/wiki/9-Pict-Radial-Shapes) |
| 吹き出し | [Pict-Speech-Balloons](https://github.com/bluehive/my-pict-rhombus/wiki/10-Pict-Speech-Balloons) |
| コード as Pict | [Code-as-Picts](https://github.com/bluehive/my-pict-rhombus/wiki/11-Code-as-Picts) |
| **サンプル: フラクタル** | [Examples-Fractals](https://github.com/bluehive/my-pict-rhombus/wiki/Examples-Fractals)（静的・pict 構築可視化・**big-bang 動的再生**） |
| **グラフィック系比較** | [Graphics-Libraries-Overview](https://github.com/bluehive/my-pict-rhombus/wiki/Graphics-Libraries-Overview) |
| **Rhombus Essentials** | [Rhombus-Essentials](https://github.com/bluehive/my-pict-rhombus/wiki/Rhombus-Essentials)（re-sketching-rhombus からコピー） |
| **Rhombus Cheat Sheet** | [Rhombus-Cheat-Sheet](https://github.com/bluehive/my-pict-rhombus/wiki/Rhombus-Cheat-Sheet)（re-sketching-rhombus からコピー） |
| **Shrubbery 記法** | [Shrubbery-Notation](https://github.com/bluehive/my-pict-rhombus/wiki/Shrubbery-Notation) |

## 実行環境（重要）

サンプルは **Rhombus**（`#lang rhombus`）と **rhombus-pict** が必要です。  
Ubuntu 同梱の **Racket 8.10** には Rhombus が無く、次のエラーになります:

```text
standard-module-name-resolver: collection not found
  for module path: rhombus/lang/reader
  collection: "rhombus/lang"
  ... racket/8.10/collects ...
```

### 推奨: Racket 8.18 + mise（このマシンでの例）

```bash
# いまの racket がどれか確認
which racket
racket --version
# → 8.10 なら、8.18 を PATH の先頭に
export PATH="$HOME/.local/share/mise/installs/racket/8.18/bin:$PATH"
# またはフルパスで
# ~/.local/share/mise/installs/racket/8.18/bin/racket examples/fractal-sierpinski.rhm

racket --version   # Welcome to Racket v8.18 であること

# 未導入なら（8.18 の raco で）
raco pkg install rhombus rhombus-pict-lib
```

conda の `(base)` 環境でも、**先に mise の 8.18 が `which racket` に出る**ようにしてください。  
`/usr/bin/racket`（8.10）を拾っていると、パッケージを入れても Rhombus は使えません。

### 新規に Racket を入れる場合

- [Download Racket](https://download.racket-lang.org/) の **8.14 以降**（可能なら最新）を推奨  
- または `mise install racket@8.18` など  
- その後: `raco pkg install rhombus rhombus-pict-lib`

## フラクタルサンプル

Wiki に静的 3 種・3D 風 1 種・構築可視化（pict）・動的再生（big-bang）のコードを掲載しています。

```bash
# pict 系（上の「実行環境」を済ませてから）
racket examples/fractal-sierpinski.rhm
racket examples/fractal-koch.rhm
racket examples/fractal-tree.rhm
racket examples/fractal-tetrahedron-3d.rhm
racket examples/fractal-construction-drracket.rhm   # 定義のみ。DrRacket 向け
racket examples/fractal-koch-animate.rhm            # PNG 連番（任意）

# big-bang 動的アニメ（2htdp。pict とは目的・ライブラリが異なる）
racket examples/fractal-construction-big-bang.rkt
racket examples/fractal-construction-big-bang.rkt --self-check
```

| ファイル | 内容 |
|----------|------|
| `examples/fractal-sierpinski.rhm` | シェルピンスキー（静的・**pict**） |
| `examples/fractal-koch.rhm` | コッホ雪片（静的・**pict**） |
| `examples/fractal-tree.rhm` | フラクタル木（静的・**pict**） |
| `examples/fractal-tetrahedron-3d.rhm` | シェルピンスキー四面体（3D 風・**pict**） |
| `examples/fractal-construction-drracket.rhm` | **構築過程の検査図**（pict: snapshot + `explain_anim`） |
| `examples/fractal-construction-big-bang.rkt` | **同じ幾何の動的再生**（**big-bang** / `2htdp`） |
| `examples/fractal-koch-animate.rhm` | コッホ構築の PNG 連番（pict） |

### pict と big-bang の違い（構築アニメ）

| | `fractal-construction-drracket.rhm` | `fractal-construction-big-bang.rkt` |
|--|--------------------------------------|-------------------------------------|
| **目的** | 構築過程を一覧・タイムラインで**検査** | ウィンドウで深さ進行を**再生** |
| **言語 / ライブラリ** | Rhombus + `rhombus-pict` | Racket + `2htdp/image` + `2htdp/universe` |
| **見方** | Interactions でボード評価 | **Run でキャンバスが動く** |

### DrRacket で構築アニメを見る（pict）

1. `examples/fractal-construction-drracket.rhm` を開く  
2. **Run**  
3. Interactions で `koch_board` / `sierpinski_board` / `all_boards` を評価  

### 動的再生（big-bang）

1. `examples/fractal-construction-big-bang.rkt` を**ファイル全体**で開く（Wiki 抜粋のコピペだと `MAX-DEPTH` 等が unbound になる）  
2. Language → **Determine language from source**  
3. **Run**（スペース=一時停止、`k`/`s`=モード、`q`=終了）

## Wiki の同期

翻訳本文はリポジトリの `wiki/` にあります（メインブランチでも閲覧可）。

```text
https://github.com/bluehive/my-pict-rhombus/tree/main/wiki
```

GitHub Wiki へ反映:

```bash
# 初回のみ: https://github.com/bluehive/my-pict-rhombus/wiki で
# 「Create the first page」を一度保存してから
bash scripts/publish-wiki.sh
```

## ライセンス

[MIT](LICENSE)

翻訳は学習・参照用です。正確な仕様は常に[公式ドキュメント](https://docs.racket-lang.org/rhombus-pict/index.html)を正としてください。
