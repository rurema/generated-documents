# Net::IMAP::Config#inherits_defaults?

### def inherits_defaults?(*attrs) -> bool | Rational | nil

`attrs` の属性がすべて既定値の設定から継承されているかどうかを返します。

`attrs` を省略すると、すべての属性を調べます。
すべて [Net::IMAP::Config.default](../../../method/Net=3a=3aIMAP=3a=3aConfig/s/default.md) から継承していれば true を、版ごとの既定値の設定から継承していればその版の数値([Rational](../../../class/Rational.md))を返します。
全体の設定で値を設定した属性を継承していれば nil を、`self` やほかの継承元で値を設定した属性があれば false を返します。

- **param** `attrs` -- 属性の名前のシンボル

```ruby title="例"
require 'net/imap'

p Net::IMAP::Config.new.inherits_defaults?                  # => true
p Net::IMAP::Config.new(open_timeout: 1).inherits_defaults? # => false
p Net::IMAP::Config[0.4].inherits_defaults?                 # => (2/5)
```

- **SEE** [Net::IMAP::Config#overrides?](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/overrides=3f.md)
