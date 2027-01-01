names=sexp_raw
visibility=public
kind=added
source_location=manual/api/ripper/sexp.md
since_by_name=sexp_raw=1.9.3
until_by_name=
rbs_sig=(uninitialized)

### def Ripper.sexp_raw(src, filename = '-', lineno = 1, raise_errors: false) -> object

Ruby プログラム str を解析して S 式のツリーにして返します。

- **param** `src` -- Ruby プログラムを文字列か IO オブジェクトで指定します。

- **param** `filename` -- src のファイル名を文字列で指定します。省略すると "-" になります。

- **param** `lineno` -- src の開始行番号を指定します。省略すると 1 になります。

- **param** `raise_errors` -- 真を指定すると、`src` に文法エラーがある場合に [c:SyntaxError] を発生させます。省略すると false になり、文法エラーがある場合は nil を返します。

- **raise** `SyntaxError` -- `raise_errors` が真で、`src` に文法エラーがある場合に発生します。

実行結果は、括弧の代わりに配列の要素として S 式のツリーを表現しています。

```ruby title="例"
require 'ripper'
require 'pp'

pp Ripper.sexp_raw("def m(a) nil end")
# => [:program,
#     [:stmts_add,
#      [:stmts_new],
#      [:def,
#       [:@ident, "m", [1, 4]],
#       [:paren, [:params, [[:@ident, "a", [1, 6]]], nil, nil, nil]],
#       [:bodystmt,
#        [:stmts_add, [:stmts_new], [:var_ref, [:@kw, "nil", [1, 9]]]],
#        nil,
#        nil,
#        nil]]]]
```

Ripper.sexp_raw は [m:Ripper.sexp] とは異なり解析結果を加工しません。

- **SEE** [m:Ripper.sexp]
