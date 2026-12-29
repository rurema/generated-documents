# Net::IMAP::Config#max_non_synchronizing_literal

### def max_non_synchronizing_literal -> Integer

同期しないリテラルとして送るデータの大きさの上限(バイト数)を返します。

同期しないリテラルは、サーバが続行を許可するのを待たずに送るリテラルです。
サーバの機能一覧を取得済みで、LITERAL+、LITERAL-、IMAP4rev2 のいずれかを含むときに、大きさがこの上限以下のデータを同期しないリテラルとして送ります。
LITERAL- と IMAP4rev2 では、大きさが 4096 バイト以下であることも必要です。
-1 にすると、同期しないリテラルを送りません。
既定値は 16384(16 KiB)です。
版ごとの既定値は、`0.5` 以前が -1、`0.6` 以降が 16384 です。


- **SEE** [Net::IMAP::Config#max_non_synchronizing_literal=](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/max_non_synchronizing_literal=3d.md)
