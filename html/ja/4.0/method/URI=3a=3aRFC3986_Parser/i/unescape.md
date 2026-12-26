# URI::RFC3986_Parser#unescape

### def unescape(str) -> String
### def unescape(str, escaped) -> String

[URI::RFC2396_Parser](../../../class/URI=3a=3aRFC2396_Parser.md) との互換性のためのメソッドです。

[URI::RFC2396_Parser#unescape](../../../method/URI=3a=3aRFC2396_Parser/i/unescape.md) を呼び出して、その結果を返します。

- **param** `str` -- デコード対象の文字列を与えます。
- **param** `escaped` -- デコードする部分にマッチする正規表現を与えます。

```ruby title="例"
require 'uri'
p URI::RFC3986_PARSER.unescape("a%20b") # => "a b"
```

- **SEE** [URI::RFC2396_Parser#unescape](../../../method/URI=3a=3aRFC2396_Parser/i/unescape.md)
