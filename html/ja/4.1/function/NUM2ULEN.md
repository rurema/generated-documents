# NUM2ULEN

### rb_ulen_t NUM2ULEN(VALUE x)

`x` を `rb_ulen_t` に変換します。
`rb_ulen_t` が `unsigned long` の環境では [NUM2ULONG](../function/NUM2ULONG.md)、64 ビットの mswin では [NUM2ULL](../function/NUM2ULL.md) と同じです。
範囲の扱いも同じで、`-1` のような負の Fixnum は例外にならず、大きな値になります。

- **SEE** [rb_ulen_t](../function/rb_ulen_t.md), [NUM2LEN](../function/NUM2LEN.md), [ULEN2NUM](../function/ULEN2NUM.md)
