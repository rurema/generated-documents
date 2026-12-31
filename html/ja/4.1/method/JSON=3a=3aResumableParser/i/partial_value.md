# JSON::ResumableParser#partial_value

### def partial_value -> object | nil

ここまでに解析できた内容から組み立てた値を返します。

閉じられていない配列やハッシュは、閉じられたものとみなして組み立てます。
値がまだ現れていないハッシュのキーには nil が対応します。
解析し終えてまだ取り出していない値がある場合は、その値を返します。
返す値がない場合は nil を返します。
解析の状態は変わりません。

すでに解析し終えた内側の配列やハッシュは、後で [JSON::ResumableParser#value](../../../method/JSON=3a=3aResumableParser/i/value.md) が返すものと同じオブジェクトです。
`on_load` を指定している場合は、組み立てる配列やハッシュに対しても呼び出されます。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << "[1, [2, 3,"
p parser.parse         # => false
p parser.partial_value # => [1, [2, 3]]

parser.clear
parser << '{"a":'
p parser.parse         # => false
p parser.partial_value # => {"a" => nil}

parser.clear
parser << '"abc'
p parser.parse         # => false
p parser.partial_value # => nil
```
