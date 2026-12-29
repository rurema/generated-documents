# Net::IMAP::QuotaData#to_h

### def to_h -> {Symbol => {Symbol => Integer}}
### def to_h(type) -> {Symbol => Integer}
### def to_h {|resource| ... } -> Hash

リソースの情報をハッシュにして返します。

キーはリソース名を小文字にし、`-` を `_` に変換したシンボルです。
引数もブロックも省略すると、値は `:usage` と `:limit` をキーに持つハッシュです。
`type` に `:usage` か `:limit` を指定すると、値はその整数になります。
ブロックを指定すると、各リソースを引数にブロックを呼び出し、ブロックが返すキーと値の組からハッシュを作ります。

- **param** `type` -- `:usage` か `:limit`
- **raise** `ArgumentError` -- `type` にほかの値を指定した場合や、`type` とブロックの両方を指定した場合に発生します。

```ruby title="例"
require 'net/imap'

resource = Net::IMAP::QuotaData::Resource.new("STORAGE", 10, 512)
quota = Net::IMAP::QuotaData.new("", [resource])
p quota.to_h         # => {storage: {usage: 10, limit: 512}}
p quota.to_h(:usage) # => {storage: 10}
p quota.to_h { |r| [r.name, r.limit - r.usage] } # => {"STORAGE" => 502}
```
