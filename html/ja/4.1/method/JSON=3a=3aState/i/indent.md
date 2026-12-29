# JSON::State#indent

### def indent -> String

インデントに使用する文字列を返します。
オブジェクトの中では [JSON::State#object_nl](../../../method/JSON=3a=3aState/i/object_nl.md) が、配列の中では [JSON::State#array_nl](../../../method/JSON=3a=3aState/i/array_nl.md) が空文字列の場合、インデントは出力されません。

```ruby title="例"
require "json"

json_state = JSON::State.new(indent: "\t")
json_state.indent # => "\t"
p JSON.generate({key1: "value1", key2: "value2"}, json_state)
# => "{\"key1\":\"value1\",\"key2\":\"value2\"}"
```
