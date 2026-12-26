# URI::RFC2396_Parser#regexp

### def regexp -> Hash
{: since="2.2.0"}

URI の各構成要素のパターン名をキー、それにマッチする正規表現を値とするハッシュを返します。

返されるハッシュは凍結されています。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.regexp[:ABS_URI].class  # => Regexp
p parser.regexp.frozen?          # => true
```
