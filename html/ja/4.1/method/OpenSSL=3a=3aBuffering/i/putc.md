# OpenSSL::Buffering#putc

### def putc(ch) -> object

文字 `ch` を出力し、`ch` を返します。

`ch` が文字列の場合はその先頭の 1 文字を、整数の場合はその下位 8 ビットに対応する 1 バイトを出力します。

[IO#putc](../../../method/IO/i/putc.md) と同様です。

- **param** `ch` -- 出力する文字(文字列か整数)
