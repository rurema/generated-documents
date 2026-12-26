# URI::RFC3986_Parser#regexp

### def regexp -> Hash
{: since="2.2.0"}

URI の各構成要素の名前をキー、それにマッチする正規表現を値とするハッシュを返します。

返されるハッシュは凍結されています。

```ruby title="例"
require 'uri'
parser = URI::RFC3986_PARSER
p parser.regexp[:HOST].match?("example.com")  # => true
p parser.regexp.frozen?                       # => true
```
