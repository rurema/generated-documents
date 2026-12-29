# PRIdLEN

### MACRO PRIdLEN

`rb_len_t` の値を `printf` 系の関数で出力するための書式指定子です。
`PRIdLEN`、`PRIiLEN`、`PRIoLEN`、`PRIuLEN`、`PRIxLEN`、`PRIXLEN` があり、それぞれ `d`、`i`、`o`、`u`、`x`、`X` 変換に対応します。
`"%" PRIdLEN` のように書式文字列に連結して使います。
`rb_len_t` の幅に合わせて、`long` の環境では `"l"`、64 ビットの mswin では 64 ビット整数用の接頭辞が付きます。

- **SEE** [rb_len_t](../function/rb_len_t.md)
