# サンプル: フラクタル描写 × 5

`rhombus-pict`（`import: pict open`）で描くフラクタルのサンプルです。

| # | 種類 | 内容 | リポジトリの実行例 |
|---|------|------|-------------------|
| 1 | **静的** | シェルピンスキーの三角形 | [`examples/fractal-sierpinski.rhm`](https://github.com/bluehive/my-pict-rhombus/blob/main/examples/fractal-sierpinski.rhm) |
| 2 | **静的** | コッホ雪片 | [`examples/fractal-koch.rhm`](https://github.com/bluehive/my-pict-rhombus/blob/main/examples/fractal-koch.rhm) |
| 3 | **静的** | フラクタル木 | [`examples/fractal-tree.rhm`](https://github.com/bluehive/my-pict-rhombus/blob/main/examples/fractal-tree.rhm) |
| 4 | **3D 風** | シェルピンスキー四面体（斜投影） | [`examples/fractal-tetrahedron-3d.rhm`](https://github.com/bluehive/my-pict-rhombus/blob/main/examples/fractal-tetrahedron-3d.rhm) |
| 5 | **アニメ** | コッホ雪片の構築過程（深さ 0→n） | [`examples/fractal-koch-animate.rhm`](https://github.com/bluehive/my-pict-rhombus/blob/main/examples/fractal-koch-animate.rhm) |

前提（**Racket 8.14+ と Rhombus**。Ubuntu 同梱 8.10 では動きません）:

```bash
# 8.10 だと rhombus/lang/reader が見つからない
which racket && racket --version
# mise 利用時の例:
export PATH="$HOME/.local/share/mise/installs/racket/8.18/bin:$PATH"
raco pkg install rhombus rhombus-pict-lib   # 未導入の場合
racket examples/fractal-sierpinski.rhm
```

PNG への保存は `draw.Bitmap` 経由です（各実行例に `save_png` あり）。  
スライドや REPL では pict をそのまま表示しても構いません。

関連: [3 Constructors](3-Pict-Constructors) · [4 Combiners](4-Pict-Combiners) · [5 Animators](5-Pict-Animators) · [1.2 Animated](1.2-Animated-Picts)

---

## 1. 静的 — シェルピンスキーの三角形

再帰の深さ `n` で、塗りつぶし三角形を 3 つの半分サイズに分割します。  
`stack` / `beside` / `pad` だけで幾何を組み立てる典型パターンです。

```rhombus
#lang rhombus
import: pict open

// n=0 は塗りつぶし正三角形。n を増やすと 3 個の半分サイズへ再帰。
fun sierpinski(n, size, ~fill: fill = "steelblue"):
  cond
  | n <= 0:
      triangle(~width: size,
               ~height: size * math.sqrt(3) / 2,
               ~fill: fill,
               ~line: #false)
  | ~else:
      let half = size / 2
      let s = sierpinski(n - 1, half, ~fill: fill)
      // 上に 1、下に 2
      stack(s.pad(~left: half / 2, ~right: half / 2),
            beside(s, s))

// 例: 深さ 5
sierpinski(5, 360, ~fill: "#3B6EA5").pad(12)
```

ポイント:

- `triangle` は bbox 付きの静的 pict。
- 再帰結果を `beside` / `stack` で合成するだけなので、位置計算が少ない。

---

## 2. 静的 — コッホ雪片

正三角形の各辺をコッホ曲線に置き換えます。点列を作り、`dc` + `DC.lines` で描画します。

```rhombus
#lang rhombus
import:
  pict open
  draw open

// 線分 p1→p2 を depth 回コッホ分割（終点を含む点列）
fun koch_segment(p1, p2, depth):
  cond
  | depth <= 0:
      [p2]
  | ~else:
      let [x1, y1] = p1
      let [x2, y2] = p2
      let dx = x2 - x1
      let dy = y2 - y1
      let a = [x1 + dx / 3, y1 + dy / 3]
      let b = [x1 + 2 * dx / 3, y1 + 2 * dy / 3]
      let px = dx / 3
      let py = dy / 3
      // 中間 1/3 を 60° 外側へ
      let peak = [a[0] + px * 0.5 - py * math.sqrt(3) / 2,
                  a[1] + px * math.sqrt(3) / 2 + py * 0.5]
      koch_segment(p1, a, depth - 1)
        ++ koch_segment(a, peak, depth - 1)
        ++ koch_segment(peak, b, depth - 1)
        ++ koch_segment(b, p2, depth - 1)

fun koch_points(depth, size):
  let h = size * math.sqrt(3) / 2
  let p0 = [0.0, h]
  let p1 = [size, h]
  let p2 = [size / 2, 0.0]
  [p0]
    ++ koch_segment(p0, p1, depth)
    ++ koch_segment(p1, p2, depth)
    ++ koch_segment(p2, p0, depth)

fun polyline_dc(pts, ~line: color = "navy", ~line_width: lw = 1.5):
  let xs = for List (p in pts): p[0]
  let ys = for List (p in pts): p[1]
  let min_x = math.min(& xs)
  let min_y = math.min(& ys)
  let max_x = math.max(& xs)
  let max_y = math.max(& ys)
  let w = max_x - min_x + 4
  let h = max_y - min_y + 4
  let norm = for List (p in pts):
               [p[0] - min_x + 2, p[1] - min_y + 2]
  dc(fun (d :: DC, ox, oy):
       d.pen := Pen(~color: color, ~width: lw)
       d.brush := Brush(~style: #'transparent)
       d.lines(for List (p in norm): [ox + p[0], oy + p[1]]),
     ~width: w,
     ~height: h,
     ~line: #false,
     ~fill: #false)

// 例: 深さ 4
polyline_dc(koch_points(4, 300), ~line: "darkblue", ~line_width: 1.2).pad(10)
```

ポイント:

- 自由曲線は `dc` が向く（`line` の pin 連打より簡潔）。
- 点列を bbox 原点に正規化してから描くとサイズが安定する。

---

## 3. 静的 — フラクタル木

各枝の先で左右に分岐する二分木です。セグメントを集めて `dc` で一括描画します。

```rhombus
#lang rhombus
import:
  pict open
  draw open

fun flatten(ll):
  match ll
  | []: []
  | [row, & rest]: row ++ flatten(rest)

fun tree_segs(x, y, len, ang, depth, branch_angle, segs):
  cond
  | depth < 0 || len < 1.0:
      segs
  | ~else:
      let x2 = x + len * math.cos(ang)
      let y2 = y - len * math.sin(ang)
      let segs2 = [[x, y, x2, y2], & segs]
      let segs3 = tree_segs(x2, y2, len * 0.72,
                            ang + branch_angle, depth - 1,
                            branch_angle, segs2)
      tree_segs(x2, y2, len * 0.72,
                ang - branch_angle, depth - 1,
                branch_angle, segs3)

fun tree(depth, len, branch_angle,
         ~line: color = "sienna",
         ~line_width: lw = 2.0):
  let segs = tree_segs(0.0, 0.0, len * 1.0, math.pi / 2,
                       depth, branch_angle, [])
  let xs = flatten(for List (s in segs): [s[0], s[2]])
  let ys = flatten(for List (s in segs): [s[1], s[3]])
  let min_x = math.min(& xs)
  let min_y = math.min(& ys)
  let max_x = math.max(& xs)
  let max_y = math.max(& ys)
  let w = max_x - min_x + 4
  let h = max_y - min_y + 4
  dc(fun (d :: DC, ox, oy):
       d.pen := Pen(~color: color, ~width: lw, ~cap: #'round)
       for (s in segs):
         d.line([ox + s[0] - min_x + 2, oy + s[1] - min_y + 2],
                [ox + s[2] - min_x + 2, oy + s[3] - min_y + 2]),
     ~width: w,
     ~height: h,
     ~line: #false,
     ~fill: #false)

// 例: 深さ 9、分岐角 ≈ 27.7°
tree(9, 90, math.pi / 6.5, ~line: "saddlebrown", ~line_width: 1.4).pad(10)
```

ポイント:

- 角度はラジアン（`math.pi / 2` が真上）。
- `branch_angle` と `len * 0.72` を変えると木の印象が大きく変わる。

---

## 4. 3D 風 — シェルピンスキー四面体

pict は 2D ですが、**3D 頂点を斜投影**して立体フラクタルを表現できます。  
四面体の各角に半分サイズの四面体を置き、中心は空洞です。

```rhombus
#lang rhombus
import:
  pict open
  draw open

fun flatten(ll):
  match ll
  | []: []
  | [row, & rest]: row ++ flatten(rest)

// 斜投影（真の透視投影ではない「3D 風」）
fun project(x, y, z):
  [x + 0.55 * z, y + 0.32 * z]

fun mid3(a, b):
  [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2, (a[2] + b[2]) / 2]

fun tetra_faces(depth, a, b, c, d):
  cond
  | depth <= 0:
      [[a, b, c], [a, b, d], [a, c, d], [b, c, d]]
  | ~else:
      let ab = mid3(a, b)
      let ac = mid3(a, c)
      let ad = mid3(a, d)
      let bc = mid3(b, c)
      let bd = mid3(b, d)
      let cd = mid3(c, d)
      tetra_faces(depth - 1, a, ab, ac, ad)
        ++ tetra_faces(depth - 1, ab, b, bc, bd)
        ++ tetra_faces(depth - 1, ac, bc, c, cd)
        ++ tetra_faces(depth - 1, ad, bd, cd, d)

fun face_color(avg_z, elev):
  cond
  | avg_z > elev * 0.55: "#2E86AB"
  | avg_z > elev * 0.30: "#A23B72"
  | avg_z > elev * 0.12: "#F18F01"
  | ~else: "#C73E1D"

fun draw_tetra(depth, size):
  let elev = size * math.sqrt(6) / 3
  let a = [0.0, 0.0, 0.0]
  let b = [size, 0.0, 0.0]
  let c = [size / 2, size * math.sqrt(3) / 2, 0.0]
  let d = [size / 2, size * math.sqrt(3) / 6, elev]
  let faces = tetra_faces(depth, a, b, c, d)
  let flat_pts = flatten(
    for List (f in faces):
      for List (p in f):
        project(p[0], p[1], p[2]))
  let xs = for List (p in flat_pts): p[0]
  let ys = for List (p in flat_pts): p[1]
  let min_x = math.min(& xs)
  let min_y = math.min(& ys)
  let max_x = math.max(& xs)
  let max_y = math.max(& ys)
  let w = max_x - min_x + 6
  let hh = max_y - min_y + 6
  dc(fun (dc_obj :: DC, ox, oy):
       for (f in faces):
         let pts = for List (p in f):
                     let pr = project(p[0], p[1], p[2])
                     [ox + pr[0] - min_x + 3,
                      oy + pr[1] - min_y + 3]
         let avg_z = (f[0][2] + f[1][2] + f[2][2]) / 3
         let col = face_color(avg_z, elev)
         dc_obj.pen := Pen(~color: "black", ~width: 0.4)
         dc_obj.brush := Brush(~color: col)
         dc_obj.polygon(pts),
     ~width: w,
     ~height: hh,
     ~line: #false,
     ~fill: #false)

// 例: 深さ 3
draw_tetra(3, 260).pad(12)
```

ポイント:

- 真の 3D API ではなく、**投影した 2D 多角形**の集合。
- `avg_z` で面の色を変えると奥行き感が出る（画家のアルゴリズム的な簡易版。厳密な hidden-surface ではない）。

---

## 5. アニメ — コッホ雪片の構築過程

深さ `0, 1, …, n` の静的 pict を作り、`switch` で epoch 順に並べます。  
2D フラクタルが段階的に細かくなっていく「描写過程」のアニメです。

```rhombus
#lang rhombus
import:
  pict open
  draw open

// （koch_segment / koch_points / polyline_dc は §2 と同じ）

fun set_extents(a :: Pict, i, n, sec):
  cond
  | i >= n: a
  | ~else: set_extents(a.epoch_set_extent(i, sec), i + 1, n, sec)

fun koch_construction_anim(~max_depth: max_depth = 5,
                           ~size: size = 280,
                           ~sec_per_step: sec = 0.8):
  let frames:
    for List (depth in 0..=max_depth):
      let snow = polyline_dc(koch_points(depth, size),
                             ~line: "darkblue",
                             ~line_width: 1.5)
      let label = text("depth = " ++ to_string(depth))
      stack(label.pad(~bottom: 8), snow).pad(12)
  // 各深さを 1 epoch として直列接続
  let anim = switch(& frames)
  set_extents(anim, 0, anim.duration, sec)

def anim = koch_construction_anim(~max_depth: 5)

// プレビュー: 各 epoch の静止画
// anim.snapshot(0) … anim.snapshot(anim.duration - 1)
// スライドでは anim をそのまま配置できる
anim
```

ポイント:

- `switch` … 引数 pict を**時間順に**つなぐ（[1.2 Animated](1.2-Animated-Picts)）。
- `Pict.epoch_set_extent` … 各ステップの実時間（秒）。
- `Pict.snapshot(epoch)` … ある epoch の静的 pict（PNG 連番の書き出しにも使える）。
- 連続補間したい場合は `cross_fade` / `magic_move` を挟む応用も可能（深さごと形状が大きく変わるため、段階切替の方が「構築」に向く）。

実行例は各ステップを `koch-step-0.png` … として書き出します。

```bash
racket examples/fractal-koch-animate.rhm
# → koch-step-0.png … koch-step-5.png
```

---

## PNG 保存の共通ヘルパ

実行例で使っている最小パターンです。

```rhombus
#lang rhombus
import:
  pict open
  draw open

fun save_png(p :: Pict, path :: String):
  let w = math.exact(math.ceiling(p.width))
  let h = math.exact(math.ceiling(p.height))
  let bm = Bitmap([w, h])
  let bmdc = bm.make_dc()
  bmdc.pen := Pen(~style: #'transparent)
  bmdc.brush := Brush(~color: "white")
  bmdc.rectangle(Rect([0, 0], [w * 1.0, h * 1.0]))
  p.draw(bmdc)
  bm.write(path, ~kind: #'png)
```

---

## まとめ

| 技法 | 向いているフラクタル |
|------|----------------------|
| `triangle` + `stack`/`beside` | シェルピンスキー（自己相似タイル） |
| 点列 + `dc`/`lines` | コッホ、曲線系 |
| セグメント列 + `dc`/`line` | 木・L-system 風 |
| 3D 頂点 + 斜投影 + `polygon` | 四面体・スポンジなどの「立体」 |
| `switch` + 深さフレーム | 構築過程アニメ |

次のステップ案: メンガースポンジの投影、L-system 文字列、`animate` による線分の伸長補間など。
