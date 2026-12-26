# URI::File.build

### def URI::File.build(ary)     -> URI::File
### def URI::File.build(hash)    -> URI::File
{: since="2.6.0"}

引数で与えられた URI 構成要素から URI::File オブジェクトを生成します。
引数の正当性を検査します。

受け付ける構成要素は host と path です。

path には [File](../../../class/File.md) などから得た文字列をそのまま渡さず、パーセントエンコードしてから渡してください。

- **param** `ary` -- 構成要素を表す配列を与えます。要素は次の順です。
  ```text
        [host, path]
  ```
- **param** `hash` -- 構成要素を表すハッシュを与えます。ハッシュのキーは :host, :path のいずれかです。

- **raise** `URI::InvalidComponentError` -- 各要素が適合しない場合に発生します。

```ruby title="例"
require 'uri'
p URI::File.build(['host.example.com', '/path/file.zip']).to_s
# => "file://host.example.com/path/file.zip"
p URI::File.build({:host => 'host.example.com', :path => '/ruby/src'}).to_s
# => "file://host.example.com/ruby/src"
p URI::File.build({:path => '/path/my%20file.txt'}).to_s
# => "file:///path/my%20file.txt"
```
