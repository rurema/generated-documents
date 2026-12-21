# URI::Generic#coerce

### def coerce(oth) -> [URI, URI]

引数 oth をパースして [パース後の oth, self] の配列を返します。

- **param** `oth` -- URI を表す文字列を指定します。

```ruby title="例"
require 'uri'

uri = URI("http://my.example.com")
p uri.coerce("http://foo.com")
# => [#<URI::HTTP http://foo.com>, #<URI::HTTP http://my.example.com>]
```
