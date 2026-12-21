# URI::Generic#route_to

### def route_to(dst)     -> URI::Generic

自身から dst への相対パスを返します。

- **param** `dst` -- URI を文字列かURIオブジェクトで与えます。

- **raise** `URI::BadURIError` -- 自身または `dst` が相対 URI の場合に発生します。

```ruby title="例"
require 'uri'
p URI('http://example.com/').route_to('http://example.com/foo/bar.html')
  
# => #<URI::Generic foo/bar.html>
```
