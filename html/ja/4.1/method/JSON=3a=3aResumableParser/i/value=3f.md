# JSON::ResumableParser#value?

### def value? -> bool

[JSON::ResumableParser#value](../../../method/JSON=3a=3aResumableParser/i/value.md) で取り出せる値があれば true を返します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << "[1]"
p parser.value? # => false
p parser.parse  # => true
p parser.value? # => true
p parser.value  # => [1]
p parser.value? # => false
```
