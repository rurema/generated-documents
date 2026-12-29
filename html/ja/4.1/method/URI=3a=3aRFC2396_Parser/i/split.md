# URI::RFC2396_Parser#split

### def split(uri) -> [String | nil]
{: since="2.2.0"}

`uri` を `regexp[:ABS_URI]` または `regexp[:REL_URI]` で分割した文字列の配列を返します。

各要素の種類と順番は [URI.split](../../../method/URI/s/split.md) と同じで、scheme, userinfo, host, port, registry, path, opaque, query, fragment の順です。`uri` が空文字列の場合は、path だけが空文字列の配列を返します。

- **param** `uri` -- 分割したい URI を文字列として与えます。

- **raise** `URI::InvalidURIError` -- 分割に失敗した場合に発生します。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.split("http://user@example.com:8080/path/to?q=1#frag")
# => ["http", "user", "example.com", "8080", nil, "/path/to", nil, "q=1", "frag"]
p parser.split("mailto:foo@example.com")
# => ["mailto", nil, nil, nil, nil, nil, "foo@example.com", nil, nil]
```
