# Rhombus 画像プログラミング クイック入門 (Quick: An Introduction to Rhombus with Pictures)

> **公式チュートリアル原文**: [Quick: An Introduction to Rhombus with Pictures](https://docs.racket-lang.org/rhombus-quick/index.html)  
> 本ドキュメントは、公式の Rhombus クイック入門ガイドを日本語にステップバイステップで翻訳・解説したものです。

---

## 概要

このチュートリアルでは、画像描画ライブラリを使いながら **Rhombus** プログラミング言語の基本を学びます。  
プログラミングの世界では「1つの画像は 500 回の 'Hello World' に匹敵する」と言われます。美術的な作品を作る目的でなくても、画像ライブラリを使った例は言語の核心的な概念（関数、アノテーション、イミュータブルリスト、高階関数、マクロ等）を非常に分かりやすく伝えてくれます。

実行環境としては **DrRacket**（または Racket 8.18+ 環境）を使用することを推奨します。

---

## 1. 準備 (Ready...)

[Rhombus のダウンロードページ](https://rhombus-lang.org/download.html) から Rhombus / Racket 8.18 以上をインストールし、DrRacket を起動します。

---

## 2. 設定 (Set...)

画像を扱うために、まず画像描画関数をインポートします。  
DrRacket の上部エリア（**定義エリア / Definitions Area**）に以下のコードを入力します。

```rhombus
#lang rhombus
import:
  pict open
```

入力後、**Run** ボタンをクリックします。カーソルが下部の**相互作用エリア (Interactions Area)** に移動します。

---

## 3. スタート！ (Go!)

相互作用エリアの `>` プロンプトの後に式を入力して Enter を押すと、Rhombus が式を評価して結果を出力します。

### 基本的な値と四則演算・メソッド呼び出し

```rhombus
> 5
5
> "art gallery"
"art gallery"
> 1 + 2
3
> math.max(1, 3)
3
> "art gallery".titlecase()
"Art Gallery"
```

### 図形の作成 (`circle`)

`circle()` 関数を呼び出すと、画像オブジェクト（Pict）が作成され、相互作用エリアに結果画像として直接描画されます。

```rhombus
> circle()
```
![circle](https://docs.racket-lang.org/rhombus-quick/pict.png)

### キーワード引数 (`~size`, `~fill`, `~width`, `~height`)

Rhombus のキーワード引数は波線 **`~`** で始まり、`~keyword: value` の形式で指定します。

```rhombus
> circle(~size: 20, ~fill: "red")
```
![red circle](https://docs.racket-lang.org/rhombus-quick/pict_2.png)

```rhombus
> rectangle(~width: 10, ~height: 20, ~line: "blue")
```
![blue rectangle](https://docs.racket-lang.org/rhombus-quick/pict_3.png)

### 誤った引数を渡した場合のエラー

```rhombus
> circle(20, "red")
circle: arity mismatch;
 the expected number of arguments does not match the given number
  expected: 0 plus optional arguments with keywords ~arc, ~around,
            ~duration, ~end, ~epoch, ~fill, ~line, ~line_width, ~order,
            ~refocus, ~size, and ~start
  given: 2
```
DrRacket ではエラーの原因となった箇所がピンク色でハイライト表示されます。

### 図形の結合 (`beside`)

`beside` 関数を使用すると、複数の画像を横に並べて結合できます。

```rhombus
> beside(circle(~size: 20),
         rectangle(~width: 10, ~height: 20),
         ~sep: 5)
```
![beside](https://docs.racket-lang.org/rhombus-quick/pict_4.png)

> 💡 **ヒント**: DrRacket 上で `beside` にカーソルを合わせて **F1** キーを押すと、公式ドキュメントの該当ページがブラウザで開きます。

---

## 4. 定義 (Definitions)

同じ円や長方形を何度も再利用するには、名前（変数）をつけて定義すると便利です。  
上部の**定義エリア**に以下のように `def` を追加します。

```rhombus
#lang rhombus
import:
  pict open

def c = circle(~size: 10)
def r = rectangle(~width: 10, ~height: 20)
```

**Run** を押すと、相互作用エリアで定義した変数 `c` や `r` を自由に呼び出せます。

```rhombus
> r
```
![r](https://docs.racket-lang.org/rhombus-quick/pict_5.png)

```rhombus
> beside(c, r)
```
![c and r](https://docs.racket-lang.org/rhombus-quick/pict_6.png)

```rhombus
> beside(~sep: 20, c, r, c)
```
![c r c](https://docs.racket-lang.org/rhombus-quick/pict_7.png)

### 関数の定義 (`fun`)

新しい関数を定義するには **`fun`** キーワード、関数名、カッコで囲んだ引数名、コロン `:`、そしてインデントされたボディブロックを記述します。

```rhombus
fun cell(n):
  // 2つのスラッシュで始まる行はコメントです。
  // 以下の式が関数の戻り値となります。
  rectangle(~width: n, ~height: n, ~fill: ColorMode.inherit)
```

```rhombus
> cell(10)
```
![cell 10](https://docs.racket-lang.org/rhombus-quick/pict_8.png)

---

## 5. アノテーション (Annotations)

先ほどの `cell` 関数は、不正な型の引数をそのまま `rectangle` に渡してしまうため、エラーメッセージが親切ではありません。

```rhombus
> cell("red")
rectangle: argument does not satisfy annotation
  argument: "red"
  annotation: AutoReal
```

引数と戻り値に **アノテーション (`::`)** を付与することで、型の検証と静的最適化（Static Dispatch）を行えます。

```rhombus
fun cell(n :: Real) :: Pict:
  rectangle(~width: n, ~height: n, ~fill: ColorMode.inherit)
```

```rhombus
> cell(10).colorize("blue")
```
![blue cell](https://docs.racket-lang.org/rhombus-quick/pict_9.png)

戻り値に `:: Pict` アノテーションをつけることで、`.colorize("blue")` の呼び出しが動的探索ではなく、静的な `Pict.colorize` メソッドとして高速かつ安全に解決されます。

---

## 6. ローカルバインディング (Local Binding)

関数内でのローカル変数の宣言には **`def`** または **`let`** を使用します。

### `def` によるローカル変数

```rhombus
fun checker(p1 :: Pict, p2 :: Pict) :: Pict:
  def top = beside(p1, p2)
  def bottom = beside(p2, p1)
  stack(top, bottom)
```

```rhombus
> checker(cell(10).colorize("black"),
          cell(10).colorize("red"))
```
![checker](https://docs.racket-lang.org/rhombus-quick/pict_10.png)

### `let` によるスコープとシャドーイング

ローカルブロック内では `def` よりも **`let`** が好まれます。`let` は同名の変数を後から再宣言（シャドーイング）することを許可します。

```rhombus
fun checkerboard(p :: Pict) :: Pict:
  let result = checker(p.colorize("black"),
                       p.colorize("red"))
  let result = checker(result, result)
  let result = checker(result, result)
  result
```

```rhombus
> checkerboard(cell(10))
```
![checkerboard](https://docs.racket-lang.org/rhombus-quick/pict_11.png)

---

## 7. 関数は「値」である (Functions are Values)

Rhombus では関数も数値や画像と同じ「第1級の値（First-class values）」です。

```rhombus
> circle
#<function:circle>
```

### 高階関数と型アノテーション (`->`)

関数を受け取る関数を定義する際、`引数型 -> 戻り値型` の形式で関数の型アノテーションを指定します。

```rhombus
fun series(mk :: Int -> Pict) :: Pict:
  beside(~sep: 4, mk(5), mk(10), mk(20))
```

```rhombus
> series(cell)
```
![series cell](https://docs.racket-lang.org/rhombus-quick/pict_12.png)

### 匿名関数 (Anonymous Functions / Lambda)

`circle` はキーワード引数を取るため、そのまま `series(circle)` とは渡せません。このような場合は名前のない **`fun (n): ...`（匿名関数）** を直接渡します。

```rhombus
> series(fun (n): circle(~size: n))
```
![series circle](https://docs.racket-lang.org/rhombus-quick/pict_13.png)

---

## 8. リスト (Lists)

Rhombus のリストは角かっこ **`[...]`** で記述し、要素は**不変（Immutable）**です。

```rhombus
> ["red", "green", "blue"]
["red", "green", "blue"]

> [circle(~size: 10), rectangle(~width: 10, ~height: 20)]
[#<pict>, #<pict>]
```

### リストの操作とメソッド (`++`, `.remove`, `.add`, `List.map`)

```rhombus
def colors = ["red", "orange", "yellow", "green", "blue", "purple"]
def favorite_colors = colors.remove("green").add("pink")
```

```rhombus
> favorite_colors
["red", "orange", "yellow", "blue", "purple", "pink"]

> colors[0]
"red"

> favorite_colors ++ ["black", "white"]
["red", "orange", "yellow", "blue", "purple", "pink", "black", "white"]
```

`List.map` メソッドを使うと、リストの全要素に関数を適用した新しいリストを作成できます。

```rhombus
fun rainbow(p :: Pict) :: List.of(Pict):
  colors.map(fun (c): p.colorize(c))
```

```rhombus
> rainbow(cell(10))
```
![rainbow](https://docs.racket-lang.org/rhombus-quick/pict_16.png)

### スプライス演算子 (`&`)

可変長引数を取る関数（`stack` など）にリスト要素を個別の引数として展開して渡すには **`&`** 演算子を使用します。

```rhombus
> stack(& rainbow(cell(10)))
```
![stack rainbow](https://docs.racket-lang.org/rhombus-quick/pict_22.png)

---

## 9. パターンと繰り返し (Patterns and Repetitions)

Rhombus では変数バインドの位置で **パターンマッチング（構造分解）** が使えます。

```rhombus
fun grid([[a :: Pict, b :: Pict],
          [c :: Pict, d :: Pict]]) :: Pict:
  stack(beside(a, b),
        beside(c, d))
```

```rhombus
> grid([[cell(10).colorize("red"),    cell(10).colorize("orange")],
        [cell(10).colorize("yellow"), cell(10).colorize("green")]])
```
![grid](https://docs.racket-lang.org/rhombus-quick/pict_11.png)

---

## 10. コードをデータとして扱う (Code as Data & Macros)

Rhombus のシングルクォート **`'...'`** は構文（Syntax Object）を引用します。マクロ定義を使うことで、新しい言語構文を自作・拡張できます。

```rhombus
macro 'twopict: $p1; $p2':
  'beside($p1, $p2)'
```

---

## 11. モジュール (Modules)

Rhombus プログラムはファイル（モジュール）として分割し、`import` を使って安全に結合・再利用できます。

```rhombus
import:
  "my_library.rhm" open
```

---

## 12. 次のステップ (Where to Go From Here)

本チュートリアルで学んだ概念（関数、アノテーション、イミュータブルデータ構造、パターンマッチ、マクロ）は、Rhombus のあらゆるプログラムの基盤となります。

さらに詳しく学びたい場合は、公式ドキュメントを参照してください：
- 📘 [Rhombus Guide](https://docs.racket-lang.org/rhombus-guide/) — 言語仕様の総合ガイド
- 🎨 [Rhombus Pict Reference](https://docs.racket-lang.org/rhombus-pict/) — 画像描画ライブラリのリファレンス
