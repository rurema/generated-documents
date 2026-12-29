# JSON?.dump

### module_function def dump(object, io = nil, limit = nil, options = nil) -> String | IO

与えられたオブジェクトを JSON 形式の文字列に変換してダンプします。

与えられたオブジェクトを引数として [JSON?.generate](../../../method/JSON/m/generate.md) を呼び出します。

- **param** `object` -- ダンプするオブジェクトを指定します。

- **param** `io` --  [IO](../../../class/IO.md) のように write メソッドを実装しているオブジェクトを指定します。

- **param** `limit` -- 指定した場合、limit 段以上深くリンクしたオブジェクトをダンプできません。
           `limit` は非推奨です。代わりに `options` の `:max_nesting` を指定してください。

- **param** `options` -- [JSON?.generate](../../../method/JSON/m/generate.md) と同じオプションをハッシュで指定します。
           キーワード引数の形でも指定できます。
           `rfc8785: true` を指定した場合は、`allow_nan` を偽として扱います。

- **raise** `JSON::NestingError` -- オブジェクトのネストの深さが `limit` または `:max_nesting` を越えた場合に発生します。

```ruby title="例"
require "json"

p JSON.dump({ name: "tanaka", age: 19 }) # => "{\"name\":\"tanaka\",\"age\":19}"
```

```ruby title="例"
require "json"

File.open("test.txt", "w") do |f|
  p JSON.dump([[[[[[[[[[]]]]]]]]]], f, 10) # => #<File:test.txt>
  JSON.dump([[[[[[[[[[[]]]]]]]]]]], f, 10) # ~> nesting of 11 is too deep. Did you try to serialize objects with circular references? (JSON::NestingError)
end
```

- **SEE** [Marshal](../../../class/Marshal.md), [Marshal?.dump](../../../method/Marshal/m/dump.md)
