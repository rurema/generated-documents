# URI::Parser

### const Parser -> Class

パーサのクラスです。

デフォルトでは [URI::RFC3986_Parser](../../../class/URI=3a=3aRFC3986_Parser.md) です。[URI.parser=](../../../method/URI/s/parser=3d.md) を呼び出すと、設定したパーサのクラスに変わります。

```ruby title="例"
require 'uri'
p URI::Parser # => URI::RFC3986_Parser
```
