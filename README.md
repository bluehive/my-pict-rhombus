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

## フラクタルサンプル

Wiki に静的 3 種・3D 風 1 種・構築アニメ 1 種のコードを掲載しています。実行用スクリプト:

```bash
raco pkg install rhombus-pict-lib   # 未導入なら
racket examples/fractal-sierpinski.rhm
racket examples/fractal-koch.rhm
racket examples/fractal-tree.rhm
racket examples/fractal-tetrahedron-3d.rhm
racket examples/fractal-koch-animate.rhm   # koch-step-*.png を出力
```

| ファイル | 内容 |
|----------|------|
| `examples/fractal-sierpinski.rhm` | シェルピンスキーの三角形（静的） |
| `examples/fractal-koch.rhm` | コッホ雪片（静的） |
| `examples/fractal-tree.rhm` | フラクタル木（静的） |
| `examples/fractal-tetrahedron-3d.rhm` | シェルピンスキー四面体（斜投影・3D 風） |
| `examples/fractal-koch-animate.rhm` | コッホ構築過程（`switch` アニメ） |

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
