# 8. Pict テキストレイアウト（Pict Text Layout）

原文: https://docs.racket-lang.org/rhombus-pict/text.html

```rhombus
import: pict/text open
```

## 概要

文書・スライド向けのテキスト装飾と段落レイアウトです。

## 装飾・スタイル

| 名前 | 内容 |
|------|------|
| `t` / `bold` / `italic` / `underline` | 本文・強調 |
| `tt` / `roman` | 等幅・ローマン |
| `subscript` / `superscript` / `strikethrough` | 添字・打消し |
| `boldly` / `italicly` / `ttly` / `romanly` | スタイル適用ヘルパ |

## 段落

| 名前 | 内容 |
|------|------|
| `lines` / `para` | 行・段落 |
| `item` / `subitem` | 箇条書き |
| `verbatim` | 整形済み |

## パラメータ

`current_font`、`current_font_to_tt` / `to_roman`、`current_para_width`、`current_line_sep` など。

複数行テキストのベースラインや `paragraph_end_bounds` は、静的 pict の章（[1.1](1.1-Static-Picts)）と組み合わせて使います。
