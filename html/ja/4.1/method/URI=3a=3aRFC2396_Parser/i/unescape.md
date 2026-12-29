# URI::RFC2396_Parser#unescape

### def unescape(str) -> String
### def unescape(str, escaped) -> String
{: since="2.2.0"}

`str` の中のパーセントエンコードされた部分を元の文字に戻した文字列を返します。

返される文字列のエンコーディングは、`str` のエンコーディングです。ただし `str` が US-ASCII の場合は UTF-8 になります。

- **param** `str` -- デコード対象の文字列を与えます。
- **param** `escaped` -- デコードする部分にマッチする正規表現を与えます。省略した場合は `regexp[:ESCAPED]` が使われます。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.unescape("http%3A%2F%2Fexample.com%2F%E3%81%BB%E3%81%92")
# => "http://example.com/ほげ"
p parser.unescape("a%20b%20c", /%20/)
# => "a b c"
```

- **SEE** [URI::RFC2396_Parser#escape](../../../method/URI=3a=3aRFC2396_Parser/i/escape.md)
