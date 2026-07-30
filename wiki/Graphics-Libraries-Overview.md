# Rhombus / Racket グラフィック系ライブラリ概要

Rhombus 周辺でよく出てくる **pict / draw / slideshow / big-bang** の特徴・できること・できないこと・アニメーションの有無を整理した比較メモです。

| ライブラリ | パッケージ（例） | 公式ドキュメント |
|------------|------------------|------------------|
| **pict** | `rhombus-pict-lib` | https://docs.racket-lang.org/rhombus-pict/ |
| **draw** | `rhombus-draw-lib` | https://docs.racket-lang.org/rhombus-draw/ |
| **slideshow** | `rhombus-slideshow-lib` | https://docs.racket-lang.org/rhombus-slideshow/ |
| **big-bang** | `htdp-lib`（`2htdp/universe`） | https://docs.racket-lang.org/teachpack/2htdpuniverse.html |

関連:

- 本 Wiki の pict 章一覧 → [Home](Home)
- フラクタルサンプル（pict 構築可視化 §5 / big-bang 動的再生 §6）→ [Examples-Fractals](Examples-Fractals)
- Processing 風の imperative スケッチ → [re-sketching-rhombus](https://github.com/bluehive/re-sketching-rhombus)（別リポジトリ）

---

## 一望比較

| 観点 | **pict** | **draw** | **slideshow** | **big-bang** |
|------|----------|----------|---------------|--------------|
| パラダイム | **関数型**の絵の合成 | **命令型**の描画（DC へ描く） | プログラムでスライド生成 | **イベント駆動**の世界状態 |
| 主用途 | 図・文書・アニメの部品 | 低レベル 2D（線・塗り・Bitmap） | プレゼン再生 | 教育用インタラクティブ・シミュレーション |
| Rhombus 公式ラッパ | あり（`import: pict`） | あり（`import: draw`） | あり（`import: slideshow`） | **なし**（Racket / HtDP 本体） |
| アニメ「データ」 | あり（epoch / time box） | なし（1 フレーム描画） | 再生エンジンあり | クロック・入力で状態遷移 |
| DrRacket で絵が出る | 静的 pict は可 | Bitmap 等は別途 | 専用ビューア | ウィンドウが開く |
| DrRacket で自動再生 | 原則しない（snapshot 等） | — | ビューアで可 | 実行すると動く |
| 入力（キー/マウス） | なし | なし | スライド操作中心 | **あり**（on-key / on-mouse 等） |
| ゲーム・リアルタイム | 向かない | 下地には使える | 向かない | 教育範囲なら向き |
| 論文図・Scribble | 向き | 向きにくい（部品向き） | 間接（pict 経由） | 向かない |
| 3D | なし（投影は自前） | なし | なし | なし |

レイヤの関係（ざっくり）:

```text
  [ big-bang ]     教育用ワールド（2htdp/image + イベント）
        │
  [ slideshow ]    プレゼン再生（pict の epoch を時間に対応）
        │
  [ pict ]         関数型 2D（静的 + アニメデータ）
        │  dc / Bitmap などで接続
  [ draw ]         PostScript 風の描画プリミティブ
        │
  [ GUI / 画面 ]   racket/gui, rhombus-gui, キャンバス 等
```

`pict` の `dc(...)` や `Bitmap` 保存は内部で **draw** を使う。  
`slideshow` は **pict を再エクスポート**し、アニメ pict の **再生側**になる。

---

## 1. pict — Functional Pictures

```rhombus
import: pict open
// raco pkg install rhombus-pict-lib
```

### 特徴

- **関数型**: 図形を値として合成（`beside` / `stack` / `overlay` / `pin` など）。
- **静的 pict** と **アニメ pict** を同じ `Pict` 体系で扱う。
- アニメは **time box / epoch / extent** モデル（スライド進行 + 遷移秒数向け）。
- 公式用途: 論文図、Scribble、画面、Bitmap / ベクタ保存、Slideshow の素材。

### できること

| できる | 例 |
|--------|-----|
| 基本図形・テキストの合成 | `rectangle`, `circle`, `triangle`, `text` |
| レイアウト | `beside`, `stack`, `overlay`, `pad`, `pin` |
| 自由描画の埋め込み | `dc(fun (d, x, y): …)`（中で draw を使う） |
| アニメの**構築** | `animate`, `switch`, `time_pad`, `sustain`, `cross_fade`, `magic_move` |
| 瞬間の切り出し | `Pict.snapshot(epoch, n)` |
| タイムラインの検査図 | `explain_anim` |
| ファイル出力 | draw の `Bitmap` 経由で PNG 等 |

### できないこと / 弱いこと

| できない・弱い | 理由 |
|----------------|------|
| DrRacket Interactions で**勝手に再生** | 印刷・変換は `snapshot()`（先頭フレーム） |
| キー入力・マウスで状態を変える | 描画ライブラリであり入力ループを持たない |
| 真の 3D | 斜投影などは自前計算 |
| Processing 風の imperative `setup`/`draw` ループ | 別系統（re-sketching や big-bang） |

### アニメーション

| 項目 | 内容 |
|------|------|
| **有無** | **あり**（アニメ pict として） |
| **意味** | 「時刻 → 静的 pict」の**データ** |
| **再生** | Slideshow / GIF / 自前 GUI / snapshot ストリップ |
| **DrRacket** | `snapshot` 列・`explain_anim` が現実的（[Examples-Fractals](Examples-Fractals) §5） |

詳細: [1.2 Animated](1.2-Animated-Picts) · [5 Animators](5-Pict-Animators) · 原文 https://docs.racket-lang.org/rhombus-pict/animate.html

---

## 2. draw — Drawing Toolkit

```rhombus
import: draw open
// raco pkg install rhombus-draw-lib
```

### 特徴

- Racket `racket/draw` の Rhombus ラッパ。
- **PostScript 風**: 線・塗り・パス・Bitmap コピー・α・アフィン変換。
- **状態付き DC**（Pen / Brush / Font を設定して描く）が中心。
- pict の「下層」や、GUI キャンバスへの直接描画に使う。

### できること

| できる | 例 |
|--------|-----|
| 線・多角形・矩形など | `DC.line`, `polygon`, `rectangle`, `lines` |
| パス | `Path` |
| 色・ペン・ブラシ | `Color`, `Pen`, `Brush` |
| ビットマップ | `Bitmap`, `Bitmap.write`（PNG 等） |
| 変換・クリップ・α | ドキュメント Overview 各節 |

### できないこと / 弱いこと

| できない・弱い | 理由 |
|----------------|------|
| 高レベルな「図の合成」 | レイアウトは自分で座標計算 |
| タイムライン付きアニメモデル | 1 回の描画操作の集まり |
| 入力イベント | GUI 層の仕事 |
| スライド進行 | slideshow の仕事 |

### アニメーション

| 項目 | 内容 |
|------|------|
| **有無** | **ライブラリ単体としてはなし** |
| 補足 | ループやタイマーと組み合わせればフレーム描画は可能だが、モデルは提供しない |

---

## 3. slideshow — Presentation Tool

```rhombus
import: slideshow open
// raco pkg install rhombus-slideshow-lib
// pict / pict/text を再エクスポート
```

### 特徴

- プログラムとしてスライドを**生成・実行**（WYSIWYG ではない）。
- Rhombus 版は **pict のアニメ**を活かし、Racket `slideshow` の `play-n` 等に載せる。
- `slide` 構文・配置・ビューア操作・コマンドライン実行。

### できること

| できる | 例 |
|--------|-----|
| スライドの定義と実行 | `slide`, コンテンツ DSL |
| pict アニメの**再生** | epoch 進行 + extent に応じた遷移 |
| ステージング・整列 | slide サブ言語 |
| キー操作で進む | プレゼンビューア |

### できないこと / 弱いこと

| できない・弱い | 理由 |
|----------------|------|
| 一般的なゲームループ | プレゼン用途 |
| 自由なウィジェット UI | ビューアはスライド用 |
| 低レベル DC だけでの描画設計 | 素材は pict 側 |

### アニメーション

| 項目 | 内容 |
|------|------|
| **有無** | **あり（再生側）** |
| **意味** | pict の epoch / extent を実時間・スペースキー進行に対応 |
| **DrRacket** | スライドとして走らせる／コマンドラインでビューア |

原文: https://docs.racket-lang.org/rhombus-slideshow/

---

## 4. big-bang — Worlds（HtDP / 2htdp）

```racket
(require 2htdp/universe)
(require 2htdp/image)
;; package: htdp-lib
```

Rhombus には **同名の第一級パッケージは無い**。  
Racket / 学生言語から使う **教育用インタラクティブ世界**。Rhombus からは `#lang racket` 連携や `lib("2htdp/universe.rkt")` 経由が現実的。

### 特徴

- **WorldState** を数学的関数で更新するモデル。
- 必須に近いのは **描画**（`to-draw`）; 任意で tick / key / mouse 等。
- 画像は主に **`2htdp/image`**（pict とは別系統の image API）。

### できること

| できる | 例 |
|--------|-----|
| クロック駆動シミュレーション | `on-tick` |
| キー・マウス入力 | `on-key`, `on-mouse`, `on-pad` |
| 終了条件 | `stop-when` |
| 単純アニメ | `animate`（create-image を時間で呼ぶ） |
| 分散「universe」（応用） | サーバと world のメッセージ |

### できないこと / 弱いこと

| できない・弱い | 理由 |
|----------------|------|
| 論文図の関数型合成（pict 級） | image 合成は別 API |
| スライドの epoch モデル | 用途が違う |
| Rhombus 構文での公式第一級サポート | 現状 Racket 側ライブラリ |
| 大規模 GUI アプリ | 教育・小規模向け |

### アニメーション

| 項目 | 内容 |
|------|------|
| **有無** | **あり（リアルタイム実行）** |
| **意味** | ウィンドウを開き、tick/入力で状態を更新しながら再描画 |
| **DrRacket** | Run でキャンバスが動き、Stop で止まる |

原文: https://docs.racket-lang.org/teachpack/2htdpuniverse.html

---

## 5. どれを使うか（選択ガイド）

| やりたいこと | 第一候補 |
|--------------|----------|
| 図を合成して文書・Wiki・論文に載せる | **pict** |
| PNG を細かく描きたい / パス・Pen | **draw**（± pict の `dc`） |
| 発表スライドでアニメ遷移 | **pict + slideshow** |
| DrRacket で構築過程を**一覧で見る** | **pict** + snapshot / `explain_anim`（[Examples-Fractals §5](Examples-Fractals)） |
| 同じ構築過程を**ウィンドウで再生** | **big-bang**（[Examples-Fractals §6](Examples-Fractals) · `examples/fractal-construction-big-bang.rkt`） |
| キー操作のミニゲーム・物理っぽい動き | **big-bang**（または re-sketching / GUI） |
| Processing 風 `setup`/`draw` | [re-sketching-rhombus](https://github.com/bluehive/re-sketching-rhombus) |

### re-sketching との位置関係（参考）

| | pict | re-sketching |
|--|------|--------------|
| スタイル | 関数型合成 | Processing 風 imperative |
| ループ | なし（データ） | `setup` / `draw` 自動起動 |
| アニメ | epoch データ or 外部再生 | フレームごとに `draw` |
| 入力 | なし | マウス・キー API あり |

---

## 6. アニメーション機能まとめ

| ライブラリ | アニメ「モデル」 | リアルタイム再生 | 典型 UI |
|------------|------------------|------------------|---------|
| pict | epoch / time box | 自前 or 他ライブラリ | DrRacket は静止画中心 |
| draw | なし | 自前ループのみ | — |
| slideshow | pict を再生 | **あり** | スライドビューア |
| big-bang | WorldState + handlers | **あり** | 専用キャンバス |

**誤解しやすい点**

1. pict の `animate` は **Slideshow 向けの時間付きデータ**であり、DrRacket の Run 一発再生ではない。  
2. big-bang の `animate` は **同名別物**（tick ごとに画像を作る HtDP 関数）。  
3. draw は「1 枚をどう塗るか」；時間は持たない。

---

## 7. パッケージ導入の目安

```bash
# Rhombus 系（Racket 8.14+ 推奨。Ubuntu 同梱 8.10 は Rhombus 不可）
raco pkg install rhombus rhombus-pict-lib rhombus-draw-lib rhombus-slideshow-lib

# big-bang / 2htdp（教育パッケージ）
raco pkg install htdp-lib
```

DrRacket も **同じ Racket 版**を使うこと（PATH の 8.10 と 8.18 の混在に注意）。

---

## 参考文献

- Pict: https://docs.racket-lang.org/rhombus-pict/  
- Draw: https://docs.racket-lang.org/rhombus-draw/  
- Slideshow: https://docs.racket-lang.org/rhombus-slideshow/  
- big-bang / universe: https://docs.racket-lang.org/teachpack/2htdpuniverse.html  
- Shrubbery（構文）: [Shrubbery-Notation](Shrubbery-Notation) · https://docs.racket-lang.org/shrubbery/
