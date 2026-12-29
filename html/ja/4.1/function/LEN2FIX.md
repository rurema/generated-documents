# LEN2FIX

### VALUE LEN2FIX(rb_len_t n)

`rb_len_t` の値 `n` を Fixnum に変換します。
`n` は Fixnum の範囲内でなければなりません。範囲外かもしれないときは [LEN2NUM](../function/LEN2NUM.md) を使います。
`rb_len_t` が `long` の環境では [LONG2FIX](../function/LONG2FIX.md) と同じです。

- **SEE** [rb_len_t](../function/rb_len_t.md), [FIX2LEN](../function/FIX2LEN.md)
