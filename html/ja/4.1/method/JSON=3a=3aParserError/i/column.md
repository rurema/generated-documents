# JSON::ParserError#column

### def line -> Integer | nil
### def column -> Integer | nil

パースエラーが発生した位置の行番号と桁番号を返します。

[JSON::ResumableParser](../../../class/JSON=3a=3aResumableParser.md) によって発生した例外の場合は、いずれも 0 を返します。

[JSON::NestingError](../../../class/JSON=3a=3aNestingError.md) の場合は、いずれも nil を返します。

```ruby title="例"
require "json"

begin
  JSON.parse(%Q({"a": invalid}))
rescue JSON::ParserError => e
  p e.line    # => 1
  p e.column  # => 7
  p e.message # => "unexpected character: 'invalid}' at line 1 column 7"
end
```
