# URI::RFC2396_Parser.new

### def URI::RFC2396_Parser.new(opts = {}) -> URI::RFC2396_Parser
{: since="2.2.0"}

パーサを生成します。

URI の各構成要素のパターン名をキー、パターンを表す文字列を値とするハッシュで、パーサが使うパターンを差し替えられます。このパターンから、URI の解析に使う正規表現の集合が作られます。

指定できるキーは次のとおりです。省略したキーには、それぞれ括弧内のパターンが使われます。

  - `:ESCAPED` (`URI::RFC2396_REGEXP::PATTERN::ESCAPED`)
  - `:UNRESERVED` (`URI::RFC2396_REGEXP::PATTERN::UNRESERVED`)
  - `:DOMLABEL` (`URI::RFC2396_REGEXP::PATTERN::DOMLABEL`)
  - `:TOPLABEL` (`URI::RFC2396_REGEXP::PATTERN::TOPLABEL`)
  - `:HOSTNAME` (`URI::RFC2396_REGEXP::PATTERN::HOSTNAME`)

- **param** `opts` -- パターンを差し替えるためのハッシュを与えます。

```ruby title="例"
require 'uri'
p1 = URI::RFC2396_Parser.new(:ESCAPED => "(?:%[a-fA-F0-9]{2}|%u[a-fA-F0-9]{4})")
u = p1.parse("http://example.jp/%uABCD")
p u # => #<URI::HTTP http://example.jp/%uABCD>
begin
  URI.parse(u.to_s)
rescue URI::InvalidURIError
  puts "InvalidURIError"
end
# => InvalidURIError

s = "http://example.com/ABCD"
u1 = p1.parse(s)
u2 = URI.parse(s)
p u1 == u2     # => true
p u1.eql?(u2)  # => false
```
