# Ripper.sexp

### def Ripper.sexp(src, filename = '-', lineno = 1, raise_errors: false) -> object

Ruby プログラム str を解析して S 式のツリーにして返します。

- **param** `src` -- Ruby プログラムを文字列か IO オブジェクトで指定します。

- **param** `filename` -- src のファイル名を文字列で指定します。省略すると "-" になります。

- **param** `lineno` -- src の開始行番号を指定します。省略すると 1 になります。

- **param** `raise_errors` -- 真を指定すると、`src` に文法エラーがある場合に [SyntaxError](../../../class/SyntaxError.md) を発生させます。省略すると false になり、文法エラーがある場合は nil を返します。

- **raise** `SyntaxError` -- `raise_errors` が真で、`src` に文法エラーがある場合に発生します。

実行結果は、括弧の代わりに配列の要素として S 式のツリーを表現しています。

```ruby title="例"
require 'ripper'
require 'pp'

pp Ripper.sexp("def m(a) nil end")
# => [:program,
#     [[:def,
#       [:@ident, "m", [1, 4]],
#       [:paren, [:params, [[:@ident, "a", [1, 6]]], nil, nil, nil, nil]],
#       [:bodystmt, [[:var_ref, [:@kw, "nil", [1, 9]]]], nil, nil, nil]]]]
```

パーサイベントは以下のような形式になります。

```text
[:イベント名, ...]
```

```text title="例"
[:program, ...]
```

スキャナイベントは以下のような形式になります。

```text
[:@イベント名, トークン, 位置情報(行、桁の配列)]
```

```text title="例"
[:@ident, "m", [1, 4]]
```

また、Ripper.sexp は [Ripper.sexp_raw](../../../method/Ripper/s/sexp_raw.md) とは異なり、読みやすさのために stmts_add や stmts_new のような _add、_new で終わるパーサイベントを省略します。_add で終わるパーサイベントはハンドラの引数が 0 個のものが省略されます。詳しくは [Ripper::PARSER_EVENTS](../../../method/Ripper/c/PARSER_EVENTS.md) を確認してください。

- **SEE** [Ripper.sexp_raw](../../../method/Ripper/s/sexp_raw.md)
