# URI::RFC2396_Parser#escape

### def escape(str) -> String
### def escape(str, unsafe) -> String
{: since="2.2.0"}

`str` の中の URI に使えない文字を、パーセントエンコードした文字列を返します。

返される文字列のエンコーディングは US-ASCII です。

- **param** `str` -- エンコード対象の文字列を与えます。
- **param** `unsafe` -- エンコードする文字にマッチする正規表現を与えます。省略した場合は `regexp[:UNSAFE]` が使われます。文字列を与えた場合は、その文字列に含まれる文字のどれかにマッチする正規表現として扱われます。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.escape("http://example.com/ほげ ふが")
# => "http://example.com/%E3%81%BB%E3%81%92%20%E3%81%B5%E3%81%8C"
p parser.escape("a/b c", "/ ")
# => "a%2Fb%20c"
```

- **SEE** [URI::RFC2396_Parser#unescape](../../../method/URI=3a=3aRFC2396_Parser/i/unescape.md)
