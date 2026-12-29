# Net::IMAP::Config#overrides?

### def overrides?(*attrs) -> bool

`attrs` の属性のうち 1 つでも `self` で値を設定したものがあれば真を返します。

`attrs` を省略すると、すべての属性を調べます。

- **param** `attrs` -- 属性の名前のシンボル

```ruby title="例"
require 'net/imap'

config = Net::IMAP::Config.new(open_timeout: 1)
p config.overrides?                # => true
p config.overrides?(:debug)        # => false
p Net::IMAP::Config.new.overrides? # => false
```

- **SEE** [Net::IMAP::Config#inherited?](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/inherited=3f.md)
