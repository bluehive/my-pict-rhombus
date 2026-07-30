# my-pict-rhombus

[Rhombus pict](https://docs.racket-lang.org/rhombus-pict/index.html)（**Pict: Functional Pictures**）の公式ドキュメントを、日本語で整理したリポジトリです。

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
| **サンプル: フラクタル ×5** | [Examples-Fractals](https://github.com/bluehive/my-pict-rhombus/wiki/Examples-Fractals) |
| **グラフィック系比較** | [Graphics-Libraries-Overview](https://github.com/bluehive/my-pict-rhombus/wiki/Graphics-Libraries-Overview) |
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

Wiki に静的 3 種・3D 風 1 種・構築アニメ 1 種のコードを掲載しています。実行用スクリプト:

```bash
# 上の「実行環境」を済ませてから
racket examples/fractal-sierpinski.rhm
racket examples/fractal-koch.rhm
racket examples/fractal-tree.rhm
racket examples/fractal-tetrahedron-3d.rhm
racket examples/fractal-construction-drracket.rhm   # 定義のみ。DrRacket 向け
racket examples/fractal-koch-animate.rhm            # PNG 連番（任意）
```

| ファイル | 内容 |
|----------|------|
| `examples/fractal-sierpinski.rhm` | シェルピンスキーの三角形（静的） |
| `examples/fractal-koch.rhm` | コッホ雪片（静的） |
| `examples/fractal-tree.rhm` | フラクタル木（静的） |
| `examples/fractal-tetrahedron-3d.rhm` | シェルピンスキー四面体（斜投影・3D 風） |
| `examples/fractal-construction-drracket.rhm` | **構築過程**（snapshot ストリップ + `explain_anim`） |
| `examples/fractal-koch-animate.rhm` | コッホ構築の PNG 連番出力 |

### DrRacket で構築アニメを見る

1. `examples/fractal-construction-drracket.rhm` を開く  
2. **Run**  
3. Interactions で `koch_board` や `sierpinski_board`（または `all_boards`）を評価  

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
