# JSON::ResumableParser#value

### def value -> object

解析し終えた値を返し、解析器から取り除きます。

- **raise** `ArgumentError` -- 取り出せる値がない場合に発生します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << "[1]"
p parser.parse # => true
p parser.value # => [1]
parser.value   # ~> ArgumentError: no ready value
```
