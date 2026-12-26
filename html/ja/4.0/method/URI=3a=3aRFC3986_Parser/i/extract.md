# URI::RFC3986_Parser#extract

### def extract(str) -> [String]
### def extract(str, schemes) -> [String]
### def extract(str) {|uri_str| ... } -> nil
### def extract(str, schemes) {|uri_str| ... } -> nil

[URI::RFC2396_Parser](../../../class/URI=3a=3aRFC2396_Parser.md) との互換性のためのメソッドです。

[URI::RFC2396_Parser#extract](../../../method/URI=3a=3aRFC2396_Parser/i/extract.md) を呼び出して、その結果を返します。

- **param** `str` -- 検索対象の文字列を与えます。
- **param** `schemes` -- 取り出す URI の scheme を文字列の配列で与えます。

```ruby title="例"
require 'uri'
p URI::RFC3986_PARSER.extract("a http://foo.example.org/bla b mailto:x@example.com")
# => ["http://foo.example.org/bla", "mailto:x@example.com"]
```

- **SEE** [URI::RFC2396_Parser#extract](../../../method/URI=3a=3aRFC2396_Parser/i/extract.md)
