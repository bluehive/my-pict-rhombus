# 5. Pict アニメータ（Pict Animators）

原文: https://docs.racket-lang.org/rhombus-pict/animate.html

## 概要

アニメ pict の構築と、時間軸の操作を提供します。

## 構築

| 名前 | 役割 |
|------|------|
| `animate` | `(n) -> static_pict` から 1 epoch のアニメを作る |
| `animate_map` | 写像でアニメを変換 |
| `cross_fade` | クロスフェード |
| `magic_move` | 位置・形の補間的遷移 |
| `bend.*` | イージング曲線（fast_start など） |
| `explain_anim` | デバッグ用 |

```rhombus
def fade_out = animate(fun (n): circ.alpha(1 - n),
                       ~extent: 0.5,
                       ~sustain_edge: #'before)
```

## 時間操作（Pict メソッド）

| 名前 | 役割 |
|------|------|
| `duration` | epoch 数 |
| `epoch_extent` | 各 epoch の秒 |
| `snapshot` | ある時刻の静的 pict |
| `time_pad` | 時間箱の前後パディング |
| `sustain` / `nonsustaining` | 持続／非持続 |
| `time_clip` | 時間箱外を nothing に |
| `instantaneous` | 瞬間的 |
| `time_insert` | 時間の挿入 |
| `epoch_set_extent` | epoch の長さを設定 |
| `epoch_metadata` / `epoch_set_metadata` | epoch メタデータ |

## 関連モード

`Cross.Fit`（scale など）、`Noncommon.Mode`（switch / fade）など、遷移の合わせ方を制御します。
