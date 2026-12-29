# Addrinfo#to_sockaddr

### def to_sockaddr -> String
### def to_s -> String

struct sockaddr をパックした形式の文字列に変換します。

`to_s` は非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。`to_sockaddr` を使ってください。

```ruby
require 'socket'

p Addrinfo.tcp("localhost", 80).to_sockaddr
# => "\x02\x00\x00P\x7F\x00\x00\x01\x00\x00\x00\x00\x00\x00\x00\x00"
```
