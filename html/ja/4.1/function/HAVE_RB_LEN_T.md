# HAVE_RB_LEN_T

### int HAVE_RB_LEN_T

`rb_len_t` と `rb_ulen_t`、および [LEN2NUM](../function/LEN2NUM.md) や [NUM2LEN](../function/NUM2LEN.md)、[PRIdLEN](../function/PRIdLEN.md) などのマクロが使えることを示すマクロです。
値は `1` です。
古い版もサポートする拡張ライブラリは、これが未定義のときに `typedef long rb_len_t;` やマクロを自前で定義して代用できます。

- **SEE** [rb_len_t](../function/rb_len_t.md), [rb_ulen_t](../function/rb_ulen_t.md)
