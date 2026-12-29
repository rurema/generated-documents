# Net::IMAP::Config#max_non_synchronizing_literal=

### def max_non_synchronizing_literal=(val)

同期しないリテラルとして送るデータの大きさの上限(バイト数)を設定します。

`val` は [Kernel?.Integer](../../../method/Kernel/m/Integer.md) で整数に変換します。

- **param** `val` -- 上限のバイト数。-1 で同期しないリテラルを送りません。
- **raise** `ArgumentError` -- 整数に変換できない文字列を指定した場合に発生します。

```ruby title="例"
require 'net/imap'

config = Net::IMAP::Config.new
config.max_non_synchronizing_literal = -1
p config.max_non_synchronizing_literal # => -1
```

- **SEE** [Net::IMAP::Config#max_non_synchronizing_literal](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/max_non_synchronizing_literal.md)
