# JSON::ResumableParser.new

### def JSON::ResumableParser.new(**options) -> JSON::ResumableParser

解析器を生成します。

`options` には、[JSON?.parse](../../../method/JSON/m/parse.md) のオプションのうち次のものをキーワード引数で指定できます。

`max_nesting`, `allow_nan`, `allow_trailing_comma`, `allow_comments`, `allow_control_characters`, `allow_invalid_escape`, `allow_duplicate_key`, `symbolize_names`, `freeze`, `on_load`, `decimal_class`

`object_class`, `array_class`, `create_additions` などは指定できません。

- **param** `options` -- 解析のオプションを指定します。

- **raise** `ArgumentError` -- 指定できないキーワードを指定した場合に発生します。

- **raise** `TypeError` -- `on_load` に [Proc](../../../class/Proc.md) に変換できないオブジェクトを指定した場合に発生します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new(symbolize_names: true)
parser << '{"name": "Ruby"}'
p parser.parse # => true
p parser.value # => {name: "Ruby"}

JSON::ResumableParser.new(object_class: Hash) # ~> ArgumentError: unknown keyword: object_class
```
