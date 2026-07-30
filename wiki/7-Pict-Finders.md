# 7. Pict ファインダ（Pict Finders）

原文: https://docs.racket-lang.org/rhombus-pict/find.html

## 概要

`Find` は「ある pict の、複合 pict 内での位置」を求めるためのオブジェクト群です。

## 基本

```rhombus
def comp = beside(rect, circ)
Find.left(rect).in(comp)   // x, y など
Find.left(circ).in(comp)
```

| 名前 | 役割 |
|------|------|
| `Find.in` / `maybe_in` | 親内の座標 |
| `Find.start_in` | アニメ系列内で現れ始める epoch |
| `Find.abs` / `animate` / `interpolate` | 絶対化・アニメ・補間 |
| `Find.delay` / `translate` | 遅延・平行移動 |

## 基準点

`Find.center` / `left` / `right` / `top` / `topline` / `baseline` / `bottom` と、それらの組み合わせ（`left_top` など）があります。

静的 pict に対して定義され、アニメではスナップショットの位置として解釈するのが一般的です。
