# 6. Pict 再構築（Pict Rebuilds）

原文: https://docs.racket-lang.org/rhombus-pict/rebuild.html

## 概要

複合 pict の「作り方」を再生し、途中の部品を差し替えます。

| 操作 | 役割 |
|------|------|
| `Pict.rebuild` | 構築ツリーを歩き、pre/post/config で調整 |
| `Pict.replace` | 特定 pict を別 pict に置換（rebuild の特殊ケース） |
| `Pict.configure` | 設定の調整 |
| `Pict.find_rebuilt` | 再構築後に対応する pict を探す |
| `rebuildable` | 置換可能な依存だけを明示した pict を作る |

```rhombus
comp.replace(circ, ellipse(~width: 60, ~height: 30, ~fill: "orange"))
```

再構築結果は、多くの場合、元の pict と**同じ identity** を保ち、外側の検索と整合します（[1.4](1.4-Identity)）。
