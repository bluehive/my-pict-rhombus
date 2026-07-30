# 11. コード as Picts

原文: https://docs.racket-lang.org/rhombus-pict/rhombus.html

```rhombus
import: pict/rhombus open
```

## 概要

**shrubbery / Rhombus のソース断片を、そのまま pict として描画**するライブラリです。ドキュメントやスライドにシンタックスハイライト付きコードを載せる用途向けです。

## 主なフォーム

| 名前 | 役割 |
|------|------|
| `rhombus` | リテラルな shrubbery を pict 化 |
| `rhombusblock` | ブロック形式 |
| `rhombusblock_etc` | 拡張 |

## 色・表示パラメータ

| パラメータ | 対象 |
|------------|------|
| `current_paren_color` | 括弧 |
| `current_literal_color` | リテラル |
| `current_identifier_color` | 識別子 |
| `current_plain_color` | その他 |
| `current_comment_color` | コメント |
| `current_result_color` | 結果 |
| `current_rhombus_colorize` | 彩色の有無 |
| `current_rhombus_tt` | 等幅フォント扱い |

`rhombusblock` は、静的 pict の **paragraph_end_bounds** を利用して、ネストしたエスケープを段落文脈で合成します（[1.1](1.1-Static-Picts)）。
