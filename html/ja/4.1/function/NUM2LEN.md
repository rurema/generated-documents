# NUM2LEN

### rb_len_t NUM2LEN(VALUE x)

`x` を `rb_len_t` に変換します。
`rb_len_t` が `long` の環境では [NUM2LONG](../function/NUM2LONG.md)、64 ビットの mswin では `NUM2LL` と同じです。
`rb_len_t` の範囲に収まらないときは `RangeError` が発生します。

- **SEE** [rb_len_t](../function/rb_len_t.md), [LEN2NUM](../function/LEN2NUM.md), [NUM2ULEN](../function/NUM2ULEN.md)
