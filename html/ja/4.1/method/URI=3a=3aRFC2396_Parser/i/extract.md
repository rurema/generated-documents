# URI::RFC2396_Parser#extract

### def extract(str) -> [String]
### def extract(str, schemes) -> [String]
### def extract(str) {|uri_str| ... } -> nil
### def extract(str, schemes) {|uri_str| ... } -> nil
{: since="2.2.0"}

文字列 `str` から URI らしい部分文字列を取り出します。

ブロックを与えない場合は、取り出した文字列の配列を返します。ブロックを与えた場合は、取り出した文字列を順にブロックに渡し、nil を返します。

- **param** `str` -- 検索対象の文字列を与えます。
- **param** `schemes` -- 取り出す URI の scheme を文字列の配列で与えます。省略した場合は、すべての scheme が対象になります。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
str = "text http://foo.example.org/bla and mailto:test@example.com"
p parser.extract(str)
# => ["http://foo.example.org/bla", "mailto:test@example.com"]
p parser.extract(str, ["http"])
# => ["http://foo.example.org/bla"]
parser.extract(str) {|uri_str| p uri_str }
# => "http://foo.example.org/bla"
# => "mailto:test@example.com"
```

- **SEE** [URI::RFC2396_Parser#make_regexp](../../../method/URI=3a=3aRFC2396_Parser/i/make_regexp.md)
