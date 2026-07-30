# 4. Pict 結合（Pict Combiners）

原文: https://docs.racket-lang.org/rhombus-pict/combine.html

## 概要

複数の pict を**相対配置**して新しい pict を作ります。

## 空間的結合

| 関数 | 意味 |
|------|------|
| `beside` | 横に並べる |
| `stack` | 縦に積む |
| `overlay` | 重ねる |
| `pin` | 基準 pict 上に「ピン留め」 |
| `connect` | 接続線など |
| `table` | 表形式配置 |

垂直・水平の揃え用ショートカットが多くあります。

- `beside.top` / `beside.baseline` / `beside.bottom` / …  
- `stack.left` / `stack.center` / `stack.right`  
- `overlay.center` / `overlay.left_top` / …  

```rhombus
beside(~vert: #'baseline, hello, world)
stack(~horiz: #'left, line1, line2)
overlay(circ, rect)
```

## 時間的結合（アニメ）

| 関数 | 意味 |
|------|------|
| `switch` | 順に切り替える（時間箱をずらす） |
| `concurrent` | 同時進行 |
| `sequential` | 順送りに時間箱をずらす（結合は別） |

`stack` / `overlay` は、アニメ同士の duration を合わせるとき、既定で **sustain** を使います（[1.2.3](1.2-Animated-Picts)）。`~duration: #'pad` で pad モードにできます。
