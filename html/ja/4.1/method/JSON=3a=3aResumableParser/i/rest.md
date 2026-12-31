# JSON::ResumableParser#rest

### def rest -> String

バッファのうち、まだ解析していない部分を返します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << '{"message": "unterminated message'
p parser.parse # => false
p parser.rest  # => "\"unterminated message"
```
