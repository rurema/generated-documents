# URI::RFC2396_Parser#join

### def join(*uris) -> URI::Generic
{: since="2.2.0"}

複数の URI を解析し、最初の URI に残りを順に [URI::Generic#merge](../../../method/URI=3a=3aGeneric/i/merge.md) した結果を返します。

- **param** `uris` -- 文字列または [URI::Generic](../../../class/URI=3a=3aGeneric.md) のインスタンスを与えます。最初の要素が文字列の場合は解析してから使われます。

- **raise** `ArgumentError` -- 最初の要素が文字列でも [URI::Generic](../../../class/URI=3a=3aGeneric.md) のインスタンスでもない場合に発生します。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.join("http://example.com/a/b/c", "../d").to_s
# => "http://example.com/a/d"
p parser.join("http://example.com/a/", "b", "c").to_s
# => "http://example.com/a/c"
```
