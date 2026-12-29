# rb_len_t

### typedef long rb_len_t

`String` や `Array`、`MatchData` の長さや添字を表す符号付き整数型です。
`long` ですが、64 ビットの mswin (Visual C++ でビルドした 64 ビット Windows 版) では `long` が 32 ビットのままポインタが 64 ビットなので、`int64_t` として定義されます。
32 ビットの mswin と MinGW 版では `long` です。
[RSTRING_LEN](../function/RSTRING_LEN.md) や `rb_range_beg_len` など、長さを受け渡す C API はこの型を使います。
拡張ライブラリはこれらの長さを `long` ではなく `rb_len_t` で保持してください。
64 ビットの mswin では、長さを `long` で保持すると 2GiB で切り詰められ、`rb_range_beg_len` などの出力引数に `long *` を渡すとコンパイルエラーになります。
`long` が必要なときは [rb_len2long](../function/rb_len2long.md) で変換してください。
また 64 ビットの mswin では ABI も変わるため、拡張ライブラリの再ビルドが必要です。
mswin では、拡張ライブラリのビルド時に、互換性のないポインタ型(警告 C4133)がエラーとして扱われます。`rb_len_t *` の引数に `long *` を渡す場合だけでなく、型の合わないポインタは、Ruby 4.0 までは警告が出るだけでコンパイルできていたものもコンパイルエラーになります。
古い版もサポートする拡張ライブラリは、[HAVE_RB_LEN_T](../function/HAVE_RB_LEN_T.md) が未定義のときに `typedef long rb_len_t;` などで代用できます。
extconf.rb からは `RbConfig::SIZEOF["rb_len_t"]` で大きさを取得できます。
なお 64 ビットの mswin でも Fixnum の範囲 ([FIXNUM_MAX](../function/FIXNUM_MAX.md)) は 31 ビットのままなので、[LEN2NUM](../function/LEN2NUM.md) の結果は `2**30` 以上で Bignum になります。
[feature:22400]

- **SEE** [rb_ulen_t](../function/rb_ulen_t.md), [SIZEOF_RB_LEN_T](../function/SIZEOF_RB_LEN_T.md), [HAVE_RB_LEN_T](../function/HAVE_RB_LEN_T.md), [LEN2NUM](../function/LEN2NUM.md), [NUM2LEN](../function/NUM2LEN.md)
