# 10. 吹き出し（Pict Speech Balloons）

原文: https://docs.racket-lang.org/rhombus-pict/balloon.html

```rhombus
import: pict/balloon
// 例: balloon.pin(...)
```

## 概要

漫画風の**吹き出し**を、別の pict 上に配置します。

## 主な API

| 名前 | 役割 |
|------|------|
| `balloon.pin` | `content` を `~on` のベース pict に、`~at` の finder 位置へ吹き出しとして載せる |
| `spike_to_dx` / `spike_to_dy` | 吹き出しの尖り（スパイク）方向 |
| `current_color` | 色 |
| `current_horiz_margin` / `current_vert_margin` | 余白 |
| `Compass.Direction` | 方位（スパイクの向き） |

```rhombus
// 概念例（引数は原文シグネチャに従って調整）
balloon.pin(text("Hello"),
            ~on: character_pict,
            ~at: Find.top(character_pict))
```

パッケージ: `rhombus-pict-lib`
