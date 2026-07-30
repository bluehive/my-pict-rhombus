# 2. Pict オブジェクト（Pict Objects）

原文: https://docs.racket-lang.org/rhombus-pict/pict.html

## 概要

`Pict` アノテーションを満たす値が pict です。静的・アニメの両方を含みます。主なプロパティとメソッドは次のとおりです。

## 幾何・スタイル

| 名前 | 役割 |
|------|------|
| `Pict.width` / `height` / `ascent` / `descent` | 寸法・ベースライン |
| `Pict.pad` | 余白（bbox） |
| `Pict.translate` / `scale` / `rotate` / `shear` | 変換 |
| `Pict.alpha` | 不透明度 |
| `Pict.hflip` / `vflip` | 反転 |
| `Pict.clip` | クリップ |
| `Pict.colorize` | 色付け |
| `Pict.line_width` | 線幅 |

## 構造・identity

| 名前 | 役割 |
|------|------|
| `Pict.children` | 検索可能な子 |
| `Pict.identity` | 検索用 identity |
| `Pict.launder` | identity を洗って隠す |
| `Pict.ghost` | 描画を消す（bbox は残す） |
| `Pict.blank` | 空白 |
| `Pict.refocus` | bbox を子に合わせる |
| `Pict.freeze` | 固定化 |
| `nothing` / `Nothing` | 空の pict 定数・型 |

## 段落・メタデータ

| 名前 | 役割 |
|------|------|
| `paragraph_end_bounds` / `set_paragraph_end_bounds` | 段落終端のネスト bbox |
| `metadata` / `set_metadata` | メタデータ |
| `description` / `set_description` | 説明 |
| `Pict.draw` | 描画 |

アニメでは、幅などのプロパティは時間箱開始時点のスナップショットに対応します（[1.2](1.2-Animated-Picts)）。
