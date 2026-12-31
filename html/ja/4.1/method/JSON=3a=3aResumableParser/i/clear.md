# JSON::ResumableParser#clear

### def clear -> self

バッファと解析の状態をすべて初期化します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << "[1, 2,"
p parser.parse         # => false
parser.clear
p parser.partial_value # => nil
p parser.empty?        # => true
```
