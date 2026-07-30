# Shrubbery Notation（シュラブリー記法）の解析とクイック概要

本ページは [bluehive/re-sketching-rhombus](https://github.com/bluehive/re-sketching-rhombus) の GitHub Issues に載っている解析メモを、本 Wiki に転記・整理したものです。

| Issue | 内容 |
|-------|------|
| [#1](https://github.com/bluehive/re-sketching-rhombus/issues/1) | 同タイトルの初稿（本文が途中で途切れている） |
| [#2](https://github.com/bluehive/re-sketching-rhombus/issues/2) | **完成版**（本ページの本文ソース） |

**原文ドキュメント**

- https://docs.racket-lang.org/shrubbery/index.html  
- https://docs.racket-lang.org/shrubbery/example.html（Quick Overview）

Rhombus / pict コードを読むときの前提構文です。グラフィック API の比較は [Graphics-Libraries-Overview](Graphics-Libraries-Overview) を参照。

---

https://docs.racket-lang.org/shrubbery/index.html および https://docs.racket-lang.org/shrubbery/example.html を解析した要約と概要です。

---

**Shrubbery Notation（シュラブリー記法）** は、Racket の次世代言語プロジェクトである **Rhombus（Racket 2.0）** のために設計された、**「インデント・改行感応型のテキストグループ化記法」** です。

以下に、Shrubbery Notation の概要、設計思想、構文構造、および Racket 生態系における意義を分かりやすく解説します。

---

### 1. Shrubbery Notation の概要と目的

LISP / Racket 伝統の **S式（S-expression: `(foo bar baz)`）** はマクロ拡張性に極めて優れていますが、かっこ `()` が多用される記法は初心者や一般的な言語（C系, Python等）に慣れた開発者にとってハードルとなることがありました。

Shrubbery Notation は、**「C風の見た目（`func(a, b)`）」と「Python風のインデント構文（コロン `:` とインデント）」** を持ちながら、**S式と同等の強固なマクロ拡張性と構文木構造** を提供するために生み出された記法です。

> **名前の由来（なぜ Shrubbery＝低木 なのか？）**  
> LISP の S式が完全な「木（Tree）」構造であるのに対し、Shrubbery は完全な構文木になる手前の**「中間的なグループ化（低木: Shrub）」** を提供するため、Shrubbery（低木林）と名付けられました。優先順位（Precedence）などの詳細な文法解析は、次のレイヤーである **enforestation** に委ねられます。

---

### 2. コア構造概念（Term, Group, Block, Alternative）

Shrubbery Notation は、テキストを以下の 4 つの階層概念で整理します。

```text
  Term (項)  ──>  Group (グループ)  ──>  Block (ブロック)  ──>  Alternative (分岐)
(数値,識別子)    (1行または,で区切られた式)    (:やインデントによる文)   (|で並べるパターン)
```

1. **Term（項）**
   - リテラル（数値 `42`, `3.14`, `0x10`, 文字列 `"str"`）、識別子（`pi`, `camelCase`）、演算子（`+`, `>=`, `->`）、キーワード（`~base`）など。
2. **Group（グループ）**
   - 改行、またはカンマ `,` やセミコロン `;` で区切られた式・命令のまとまり。Racket における **1 つの文（Statement / Top-level expression）** やマクロ展開の最小単位に相当します。
3. **Block（ブロック）**
   - コロン `:` またはパイプ `|` の後に続く、**インデントされた複数行のグループ集合**。Python のブロック構造に似ています。
4. **Alternative（選択肢 / 分岐）**
   - パイプ `|` を使って並べられる分岐構造（`if`, `match`, `cond` の各ケース）。

---

### 3. 主な構文ルールとコード例

#### (1) ブロックとインデント (`:` と `|`)

コロン `:` の後に改行＋インデントするとブロックになります。`if`, `match`, `cond` などの分岐はパイプ `|` で並べます。

```rhombus
// コロン ':' によるブロック記述
block:
  println("group within block")
  println("another group within block")

// パイプ '|' による条件分岐 (if)
if is_rotten(apple)
| get_another()
| take_bite()
    be_happy()

// パターンマッチ (match)
match x
| 0:
    let zero = x
    x + zero
| n:
    n + 1
```

#### (2) 行の継続（演算子で始まるインデント行）

インデントされた行が演算子（`+`, `*` など）で始まっている場合、自動的に前の行の継続とみなされます。

```rhombus
very_long_variable_name
  + also_very_long_variable_name
```

#### (3) 明示的なグループ化 (`«` と `»`)

インデントや改行に依存したくない場合、フランス語の引用符 `« ... »`（ギヨメ）を使うことで、1 行内や改行無視でブロックを明示的に表現できます。

```rhombus
block: « println("A"); println("B") »
```

#### (4) グループコメント (`#//`)

単なる 1 行コメント `//` や範囲コメント `/* ... */` に加え、**1 つのグループ構文を丸ごとコメントアウト** する `#//` が提供されています。

```rhombus
cond
| #// is_raining(): take_umbrella()   // このグループ全体がコメントアウトされる
| going_to_beach(): wear_sunscreen()
```

#### (5) At-Notation (`@...{...}`)

Scribble や Racket でおなじみの ドキュメント記述・多行文字列埋め込み記法 `@...{...}` も公式にサポートされています。

---

### 4. Shrubbery Notation の技術的意義まとめ

| 観点 | 従来の S式 (S-expression) | Shrubbery Notation |
|---|---|---|
| **見た目** | 括弧が主体 `(define (f x) (+ x 1))` | C / Python 風 `fun f(x): x + 1` |
| **空白・改行** | 完全非感応（空白無視） | 行・インデント感応 |
| **構文解析** | 完全な木構造 (AST) を直接形成 | グループ・ブロックのみ形成（詳細解析は enforestation へ） |
| **マクロ拡張性** | 極めて高い | **S式と同等レベルの高さを維持** |

---

### 5. Quick Overview（クイック概要）の全5セクション解説

`https://docs.racket-lang.org/shrubbery/example.html` の詳細要約です。

#### 1.1 Simple Terms（単純な項・トークン）

- **数値**: 10進数 (`42`, `3.14157`), 16進数 (`0x...`), 8進数 (`0o...`), 2進数 (`0b...`), 桁区切りアンダースコア (`1_048_576`).
- **識別子**: Unicode 英数字、アンダースコア `_`、絵文字シーケンス。数字以外で始まる（例: `pi`, `π`, `camelCase`, `scissor7`）。
- **キーワード**: 先頭に波線 **`~`**（例: `~base`, `~stronger_than`）。変数の束縛名と区別するための構造的要素。
- **予約構造文字**: `(` `)` `[` `]` `{` `}` `'`, `;` `,`, `:` `|`, `«` `»`, `\`, `"`, `#` `@`
- **演算子**: 予約文字以外の Unicode 記号（例: `+`, `.`, `->`, `>=`, `!^$%$`）。  
  ※ **重要**: Shrubbery 記法自体には演算子の優先順位（Precedence）概念がなく、優先順位解析は Rhombus 側のレイヤー（enforestation）が担当します。
- **真偽値・文字列**: `#true`, `#false`, `"文字列"`, `#"byte string"` (エスケープ `\n` 等)

#### 1.2 Comments（コメント）

- C言語スタイル: `//` (1行コメント), `/* ... */` (ネスト可能な複数行コメント).
- `#//`: 続く 1 つのグループ構文を丸ごと無効化する「グループコメント」。

#### 1.3 Lines and Indentation（行とインデント）

- インデント感応型（Whitespace-sensitive）。
- インデントされた演算子開始行は前行の継続。
- コロン `:` の後のインデント行がブロック。
- 分岐 `|` は `if`, `match`, `cond` の開始位置とインデントを合致させる。
- 同一行内のグループ区切りはセミコロン `;`。

#### 1.4 Parentheses, Brackets, Braces, and Quotes（かっこ類とクォート）

- 括弧 `()`, `[]`, `{}` 内では、複数行・同一行を問わずグループ区切りに **カンマ `,` が必須**（末尾カンマ許容）。
- シングルクォート `'...'` はコードの引用（構文オブジェクト）用。グループ区切りはセミコロン `;` を使用。

#### 1.5 S-Expression Interoperability（S式との相互運用）

- `#{...}` 記法により、既存の Racket S式構文に脱出可能（例: `#{list-first}`, `~#{immutable?}`）。

---

### 転記メモ

- Issue #1 は §3 のコードブロック途中で本文が途切れているため、**本 Wiki では #2 を正**とする。  
- 公式仕様の最終的な正確性は常に [Shrubbery ドキュメント](https://docs.racket-lang.org/shrubbery/) を優先する。
