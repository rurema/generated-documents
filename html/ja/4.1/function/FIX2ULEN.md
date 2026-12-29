# FIX2ULEN

### rb_ulen_t FIX2ULEN(VALUE x)

Fixnum `x` を `rb_ulen_t` に変換します。
`x` には Fixnum を指定してください。
範囲のチェックは行われず、負の Fixnum は大きな値になります。
`rb_ulen_t` が `unsigned long` の環境では [FIX2ULONG](../function/FIX2ULONG.md) と同じです。

- **SEE** [rb_ulen_t](../function/rb_ulen_t.md), [FIX2LEN](../function/FIX2LEN.md)
