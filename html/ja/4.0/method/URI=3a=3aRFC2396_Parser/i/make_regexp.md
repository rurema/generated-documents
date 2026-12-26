# URI::RFC2396_Parser#make_regexp

### def make_regexp -> Regexp
### def make_regexp(schemes) -> Regexp
{: since="2.2.0"}

URI らしい部分文字列にマッチする正規表現を返します。

`schemes` を省略した場合は `regexp[:ABS_URI_REF]` を返します。

- **param** `schemes` -- マッチさせる URI の scheme を文字列の配列で与えます。与えた場合は、それらの scheme の URI にだけマッチする正規表現を新しく作って返します。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.make_regexp == parser.regexp[:ABS_URI_REF]  # => true
p parser.make_regexp(["http", "ftp"]).match?("see ftp://a.example/x")  # => true
```
