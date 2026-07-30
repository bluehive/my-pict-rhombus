# 3. Pict コンストラクタ（Pict Constructors）

原文: https://docs.racket-lang.org/rhombus-pict/shape.html

## 概要

基本図形やテキストから pict を作る関数群です。

## 主なコンストラクタ

| 関数 | 内容 |
|------|------|
| `blank` | 空白（サイズ指定可） |
| `rectangle` / `square` | 矩形・正方形 |
| `ellipse` / `circle` | 楕円・円 |
| `triangle` / `polygon` | 三角形・多角形 |
| `line` | 線分 |
| `text` | テキスト |
| `bitmap` | ビットマップ |
| `dc` | 描画手続きベース |
| `explain_bbox` | bbox の可視化補助 |

## よく使うキーワード（概念）

| 引数 | 意味の例 |
|------|----------|
| `~width` / `~height` / `~size` | 寸法 |
| `~fill` | 塗り色 |
| `~line` | 線色（`#'inherit` で継承） |
| `~around` | 既存 pict の周りに枠 |
| `~refocus` | 枠付け後に bbox を元の pict に戻す |
| `~line_width` | 線の太さ |

```rhombus
rectangle(~width: 40, ~height: 20, ~fill: "lightblue", ~line: #'inherit)
circle(~size: 40, ~fill: "lightgreen")
text("Hello", ~font: some_font)
rectangle(~around: world.pad(2), ~refocus: world)
```

## 関連型（概念）

`Color` / `Color.Mode` / `Line.Width` / `Auto.Real` / `Refocus` / `Rounded` / `Arc.Direction`（時計回り・反時計回り）など。
