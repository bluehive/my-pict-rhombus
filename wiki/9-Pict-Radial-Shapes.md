# 9. 放射状図形（Pict Radial Shapes）

原文: https://docs.racket-lang.org/rhombus-pict/radial.html

## 概要

中心から広がる形（星・雲・歯車など）と、放射配置のユーティリティです。

## 図形

| 名前 | 内容 |
|------|------|
| `star` / `flash` / `sun` / `flower` / `cloud` | 星・閃光・太陽・花・雲 |
| `regular_polygon` | 正多角形 |
| `gear` | 歯車 |
| `radial_pict` / `Radial` / `radial` | 一般的な放射 pict |
| `arrow` / `arrow_path` | 矢印 |

`star_radial` / `flash_radial` / … のように、放射パラメータ付きの変形もあります。

## 配置

| 名前 | 内容 |
|------|------|
| `radials_pict` | 複数ラジアルの合成 |
| `evenly_spaced` / `jitter_spaced` | 等間隔・ゆらぎ付き配置 |
| `Bounding.Box.Mode` | unit / shrink / stretch など bbox の扱い |

`Radial.pict` / `Radial.path` で描画やパスを取り出せます。
