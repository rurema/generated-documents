# URI::Generic#merge!

### def merge!(rel)    -> self | nil

与えられたパス rel を自身へ連結します。
連結しても自身が変化しなかった場合は nil を返します。

Ruby 3.2.10、3.3.10、3.4.7 以降では、自身が変化した場合、設定済みの userinfo は破棄されます。[URI::Generic#merge](../../../method/URI=3a=3aGeneric/i/merge.md) が返すオブジェクトでは破棄されません。

[rfc:2396] の Section 5.2 の仕様に従います。
rel が文字列の場合は URI.parse(rel) によって、URI に変換してから連結します。

- **param** `rel` -- 連結したいパスを文字列か URI オブジェクトで与えます。

- **raise** `URI::BadURIError` -- 自身と `rel` がどちらも相対 URI の場合に発生します。

```ruby title="例"
require 'uri'
u = URI('http://example.com/')
u.merge!('/foo/bar.html')
p u.to_s                                   # => "http://example.com/foo/bar.html"
```
