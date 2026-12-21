# URI::Generic#route_from

### def route_from(src)    -> URI::Generic
### def -(src)             -> URI::Generic

与えられた URI を表す src からの相対パスを返します。

- **param** `src` -- 自身の相対パスを算出するための、ルートとなる Absolute URI を与えます。

- **raise** `URI::BadURIError` -- 自身または `src` が相対 URI の場合に発生します。

```ruby title="例"
require 'uri'
p URI('http://example.com/foo/bar.html') - 'http://example.com/'
# => #<URI::Generic foo/bar.html>
```
