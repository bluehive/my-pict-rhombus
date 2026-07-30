# Pict: Functional Pictures（日本語）

Rhombus の **pict** ライブラリは、2D の**関数型**な絵（静的・アニメーション）を組み立てるためのものです。

**実装・整備:** gork · リポジトリ: [bluehive/my-pict-rhombus](https://github.com/bluehive/my-pict-rhombus)

```rhombus
import: pict open
// パッケージ: rhombus-pict-lib
```

- **原文:** https://docs.racket-lang.org/rhombus-pict/index.html  
- **用途:** 論文図・スライド・Scribble 文書・画面描画・ビットマップ／ベクタ保存 など  

## 章一覧

| # | 章 | ページ |
|---|----|--------|
| 1 | 概要 | [1-Overview](1-Overview) |
| 1.1 | 静的 Pict | [1.1-Static-Picts](1.1-Static-Picts) |
| 1.2 | アニメ Pict | [1.2-Animated-Picts](1.2-Animated-Picts) |
| 1.3 | Nothing | [1.3-The-Nothing-Pict](1.3-The-Nothing-Pict) |
| 1.4 | 同一性 | [1.4-Identity](1.4-Identity) |
| 2 | Pict オブジェクト | [2-Pict-Objects](2-Pict-Objects) |
| 3 | コンストラクタ | [3-Pict-Constructors](3-Pict-Constructors) |
| 4 | 結合 | [4-Pict-Combiners](4-Pict-Combiners) |
| 5 | アニメータ | [5-Pict-Animators](5-Pict-Animators) |
| 6 | 再構築 | [6-Pict-Rebuilds](6-Pict-Rebuilds) |
| 7 | ファインダ | [7-Pict-Finders](7-Pict-Finders) |
| 8 | テキスト | [8-Pict-Text-Layout](8-Pict-Text-Layout) |
| 9 | 放射状図形 | [9-Pict-Radial-Shapes](9-Pict-Radial-Shapes) |
| 10 | 吹き出し | [10-Pict-Speech-Balloons](10-Pict-Speech-Balloons) |
| 11 | コード as Pict | [11-Code-as-Picts](11-Code-as-Picts) |

## ガイド・比較

| ページ | 内容 |
|--------|------|
| [Rhombus-Quick-Tutorial](Rhombus-Quick-Tutorial) | **Rhombus 公式クイック入門**（画像で学ぶステップバイステップチュートリアル翻訳） |
| [Rhombus-Essentials](Rhombus-Essentials) | **Rhombus 基本文法・シンタックス**（[re-sketching-rhombus からコピー](https://github.com/bluehive/re-sketching-rhombus/wiki/Rhombus-Essentials)） |
| [Rhombus-Cheat-Sheet](Rhombus-Cheat-Sheet) | **Rhombus 文法クイックリファレンス**（[re-sketching-rhombus からコピー](https://github.com/bluehive/re-sketching-rhombus/wiki/Rhombus-Cheat-Sheet)） |
| [Graphics-Libraries-Overview](Graphics-Libraries-Overview) | **pict / draw / slideshow / big-bang** の特徴・可否・アニメ有無 |
| [Shrubbery-Notation](Shrubbery-Notation) | シュラブリー記法（re-sketching issues [#1](https://github.com/bluehive/re-sketching-rhombus/issues/1) / [#2](https://github.com/bluehive/re-sketching-rhombus/issues/2) の転記） |

## サンプル

| ページ | 内容 |
|--------|------|
| [Examples-Fractals](Examples-Fractals) | フラクタル描写（静的 3・3D 風 1・pict 構築可視化・**big-bang 動的再生**） |

実行可能なコードはリポジトリの [`examples/`](https://github.com/bluehive/my-pict-rhombus/tree/main/examples) にもあります。

## 注意

これは公式マニュアルの**日本語翻訳・要約**および比較メモです。API の完全な契約や最新の細部は原文を参照してください。
