# rb_len2long

### long rb_len2long(rb_len_t n)

`rb_len_t` の値 `n` を `long` に変換します。
`long` に収まらないときは [rb_out_of_long](../function/rb_out_of_long.md) によって `RangeError` が発生します。
`rb_len_t` が `long` の環境では常に成功します。
64 ビットの mswin で、長さを `long` で保持している拡張ライブラリが使います。
[feature:22400]

- **SEE** [rb_len_t](../function/rb_len_t.md), [rb_len2int](../function/rb_len2int.md)
