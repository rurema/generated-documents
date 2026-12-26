# URI::RFC2396_Parser#pattern

### def pattern -> Hash
{: since="2.2.0"}

URI の各構成要素のパターン名をキー、パターンを表す文字列を値とするハッシュを返します。

返されるハッシュは凍結されています。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.pattern[:PORT]     # => "\\d*"
p parser.pattern.frozen?    # => true
```
