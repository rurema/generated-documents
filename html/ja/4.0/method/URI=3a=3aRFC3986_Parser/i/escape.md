# URI::RFC3986_Parser#escape

### def escape(str) -> String
### def escape(str, unsafe) -> String

[URI::RFC2396_Parser](../../../class/URI=3a=3aRFC2396_Parser.md) との互換性のためのメソッドです。

[URI::RFC2396_Parser#escape](../../../method/URI=3a=3aRFC2396_Parser/i/escape.md) を呼び出して、その結果を返します。

- **param** `str` -- エンコード対象の文字列を与えます。
- **param** `unsafe` -- エンコードする文字にマッチする正規表現を与えます。

```ruby title="例"
require 'uri'
p URI::RFC3986_PARSER.escape("a b") # => "a%20b"
```

- **SEE** [URI::RFC2396_Parser#escape](../../../method/URI=3a=3aRFC2396_Parser/i/escape.md)
