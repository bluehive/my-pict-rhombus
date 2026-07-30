# 1. 概要（Overview）

原文: https://docs.racket-lang.org/rhombus-pict/Overview.html

## この章について

`Pict` 型は **静的 pict** と **アニメ pict** の両方を包含します。以降の節でそれぞれを説明します。

| 節 | 内容 |
|----|------|
| [1.1 静的 Pict](1.1-Static-Picts) | 幅・高さ・描画、配置、バウンディングボックス |
| [1.2 アニメ Pict](1.2-Animated-Picts) | 時間箱・epoch・持続・スナップショット |
| [1.3 Nothing](1.3-The-Nothing-Pict) | 「何もない」pict 定数 |
| [1.4 同一性](1.4-Identity) | 検索・置換可能な identity |

```rhombus
import: pict open
```
