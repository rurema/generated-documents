# URI::WS#request_uri

### def request_uri     -> String

自身の「path + '?' + query」を文字列で返します。
query が nil である場合は、自身の path を返します。

path が空である場合には、path は「'/'」であるとします。

```ruby title="例"
require 'uri'
uri = URI::WS.build(path: '/foo/bar', query: 'test=true')
p uri.request_uri # => "/foo/bar?test=true"
p URI.parse("ws://example.com").request_uri # => "/"
```
