# URI::Generic#userinfo=

### def userinfo=(s)

自身の userinfo を設定します。

Ruby 3.2.10、3.3.10、3.4.7 以降では、`s` に password を含めなかった場合、設定済みの password は破棄されます。

- **param** `s` -- 自身の userinfo を "username" か "username:password" という形式の文字列、あるいは
         [username, password] という形式の文字列の配列で指定します。

- **raise** `URI::InvalidComponentError` -- 不正な引数 s に対して発生します。

- **raise** `URI::InvalidURIError` -- opaque と userinfo を同時に設定した場合に発生します。

```ruby title="例"
require 'uri'
u = URI('http://example.com/')
u.userinfo = 'hoge-san:jfae82kj'
p u.to_s                             # => "http://hoge-san:jfae82kj@example.com/"
  
u.userinfo = 'oreore'
p u.to_s                             # => "http://oreore@example.com/"

u.userinfo = ['you', 'akakfd']
p u.to_s                             # => "http://you:akakfd@example.com/"
```
