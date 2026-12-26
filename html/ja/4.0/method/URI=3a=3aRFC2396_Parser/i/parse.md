# URI::RFC2396_Parser#parse

### def parse(uri) -> URI::Generic
{: since="2.2.0"}

`uri` を解析して、該当する [URI::Generic](../../../class/URI=3a=3aGeneric.md) のサブクラスのインスタンスを生成して返します。

scheme に対応するクラスがない場合は、[URI::Generic](../../../class/URI=3a=3aGeneric.md) のインスタンスを返します。

- **param** `uri` -- 解析したい URI を文字列として与えます。

- **raise** `URI::InvalidURIError` -- 解析に失敗した場合に発生します。

```ruby title="例"
require 'uri'
parser = URI::RFC2396_Parser.new
p parser.parse("ldap://ldap.example.com/dc=example?user=john")
# => #<URI::LDAP ldap://ldap.example.com/dc=example?user=john>
```
