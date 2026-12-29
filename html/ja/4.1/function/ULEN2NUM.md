# ULEN2NUM

### VALUE ULEN2NUM(rb_ulen_t n)

`rb_ulen_t` の値 `n` を Fixnum か Bignum に変換します。
`rb_ulen_t` が `unsigned long` の環境では [ULONG2NUM](../function/ULONG2NUM.md)、64 ビットの mswin では [ULL2NUM](../function/ULL2NUM.md) と同じです。

- **SEE** [rb_ulen_t](../function/rb_ulen_t.md), [LEN2NUM](../function/LEN2NUM.md), [NUM2ULEN](../function/NUM2ULEN.md)
