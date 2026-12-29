# rb_len2int

### int rb_len2int(rb_len_t n)

`rb_len_t` の値 `n` を `int` に変換します。
`int` に収まらないときは `RangeError` が発生します。
[RSTRING_LENINT](../function/RSTRING_LENINT.md) などが使います。

- **SEE** [rb_len_t](../function/rb_len_t.md), [rb_len2long](../function/rb_len2long.md)
