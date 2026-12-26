# URI::PARSER

### const PARSER -> URI::RFC2396_Parser | URI::RFC3986_Parser

[URI.parser=](../../../method/URI/s/parser=3d.md) で設定された、現在のパーサです。

[URI.parser=](../../../method/URI/s/parser=3d.md) を呼び出していない場合は [URI::RFC3986_Parser](../../../class/URI=3a=3aRFC3986_Parser.md) のインスタンス([URI::RFC3986_PARSER](../../../method/URI/c/RFC3986_PARSER.md) と同じオブジェクト)です。

```ruby title="例"
require 'uri'
p URI::PARSER.class # => URI::RFC3986_Parser
```
