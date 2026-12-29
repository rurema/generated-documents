# LEN2NUM

### VALUE LEN2NUM(rb_len_t n)

`rb_len_t` の値 `n` を Fixnum か Bignum に変換します。
`rb_len_t` が `long` の環境では [LONG2NUM](../function/LONG2NUM.md)、64 ビットの mswin では [LL2NUM](../function/LL2NUM.md) と同じです。

- **SEE** [rb_len_t](../function/rb_len_t.md), [NUM2LEN](../function/NUM2LEN.md), [ULEN2NUM](../function/ULEN2NUM.md)
