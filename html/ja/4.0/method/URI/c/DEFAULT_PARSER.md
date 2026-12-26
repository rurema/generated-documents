# URI::DEFAULT_PARSER

### const DEFAULT_PARSER -> URI::RFC2396_Parser | URI::RFC3986_Parser

[URI::Generic](../../../class/URI=3a=3aGeneric.md) のコンストラクタの `parser` 引数などで、既定のパーサとして使われるオブジェクトです。

[URI::RFC3986_PARSER](../../../method/URI/c/RFC3986_PARSER.md) と同じオブジェクト([URI::RFC3986_Parser](../../../class/URI=3a=3aRFC3986_Parser.md) のインスタンス)です。

```ruby title="例"
require 'uri'
p URI::DEFAULT_PARSER.class # => URI::RFC3986_Parser
```
