# OpenSSL::Buffering#ungetbyte

### def ungetbyte(c) -> nil

指定したバイト列 `c` をバッファに読み戻します。

[IO#ungetbyte](../../../method/IO/i/ungetbyte.md) と同様です。

- **param** `c` -- 読み戻すバイト列(文字列)か整数。整数の場合は下位 8 ビットを 1 バイトとして読み戻します
