# URI::WS.build

### def URI::WS.build(ary)     -> URI::WS
### def URI::WS.build(hash)    -> URI::WS

引数で与えられた URI 構成要素から URI::WS オブジェクトを生成します。
引数の正当性を検査します。

受け付ける構成要素は userinfo, host, port, path, query です。

userinfo を渡すと、[RFC:1738] に照らして不正な ws URI が生成されます。

- **param** `ary` -- 構成要素を表す配列を与えます。要素は次の順です。
  ```text
        [userinfo, host, port, path, query]
  ```
- **param** `hash` -- 構成要素を表すハッシュを与えます。ハッシュのキーは :scheme, :userinfo, :host, :port, :path, :query のいずれかです。

- **raise** `URI::InvalidComponentError` -- 各要素が適合しない場合に発生します。

```ruby title="例"
require 'uri'
p URI::WS.build(host: 'www.example.com', path: '/foo/bar')
# => #<URI::WS ws://www.example.com/foo/bar>
p URI::WS.build([nil, "www.example.com", nil, "/path", "query"])
# => #<URI::WS ws://www.example.com/path?query>
```
