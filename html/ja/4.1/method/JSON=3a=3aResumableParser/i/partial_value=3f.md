# JSON::ResumableParser#partial_value?

### def partial_value? -> bool

組み立てている途中のドキュメントがあれば true を返します。

[JSON::ResumableParser#partial_value](../../../method/JSON=3a=3aResumableParser/i/partial_value.md) と違って、途中の値を Ruby のオブジェクトとして組み立てないため軽量です。
解析し終えてまだ取り出していない値は、組み立て中ではないため false になります。
配列やハッシュの最初の要素やキーを解析する前の状態でも false になります。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << '{"a":1,'
p parser.parse          # => false
p parser.partial_value? # => true

parser << '"b":2}'
p parser.parse          # => true
p parser.value?         # => true
p parser.partial_value? # => false
```
