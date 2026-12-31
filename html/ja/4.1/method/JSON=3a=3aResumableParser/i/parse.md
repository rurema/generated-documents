# JSON::ResumableParser#parse

### def parse -> bool

バッファから JSON のドキュメントを 1 つ解析し、解析し終えたかどうかを返します。

解析し終えた値は [JSON::ResumableParser#value](../../../method/JSON=3a=3aResumableParser/i/value.md) で取り出します。
値を取り出さないまま次の `parse` を呼ぶと、その値は破棄されます。

ドキュメントが途中で終わっている場合は false を返します。
JSON として不正な内容があった場合は例外が発生します。
この例外の [JSON::ParserError#line](../../../method/JSON=3a=3aParserError/i/line.md) と [JSON::ParserError#column](../../../method/JSON=3a=3aParserError/i/column.md) は位置を表さず、0 を返します。
例外が発生した後に同じ解析器を使い続けるには、[JSON::ResumableParser#clear](../../../method/JSON=3a=3aResumableParser/i/clear.md) を呼びます。

`on_load` に指定した手続きの中から、同じ解析器の `parse` や `<<`、`value` などを呼び出すことはできません。

- **raise** `JSON::ParserError` -- JSON として不正な内容があった場合に発生します。

- **raise** `JSON::NestingError` -- 配列やハッシュのネストが `max_nesting` より深い場合に発生します。この例外の `line` と `column` は nil を返します。

- **raise** `ArgumentError` -- `on_load` の手続きの中から同じ解析器を使った場合に発生します。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << "[1] [2, nope]"
p parser.parse # => true
p parser.value # => [1]

begin
  parser.parse
rescue JSON::ParserError => e
  p e.message # => "unexpected token 'nope]'"
  p e.line    # => 0
  p e.column  # => 0
end

parser.clear
parser << "[3]"
p parser.parse # => true
p parser.value # => [3]
```
