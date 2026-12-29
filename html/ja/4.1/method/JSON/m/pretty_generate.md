# JSON?.pretty_generate

### module_function def pretty_generate(object, options = nil) -> String

Ruby のオブジェクトを JSON 形式の文字列に変換して返します。

このメソッドは [JSON?.generate](../../../method/JSON/m/generate.md) よりも人間に読みやすい文字列を返します。


- **param** `object` -- JSON 形式の文字列に変換するオブジェクトを指定します。

- **param** `options` -- [JSON::State](../../../class/JSON=3a=3aState.md) または、to_hash や to_h メソッドでハッシュに変換可能なオブジェクトを指定できます。
       ハッシュを使用する場合指定可能なオプションは [JSON?.generate](../../../method/JSON/m/generate.md) を参照してください。

- **raise** `ArgumentError` -- `:rfc8785` オプションに真を指定した場合に発生します。

```ruby title="例"
require "json"

hash = { "name": "tanaka", "age": 19 }
puts JSON.generate(hash)
# => {"name":"tanaka","age":19}

puts JSON.pretty_generate(hash)
# => {
#      "name": "tanaka",
#      "age": 19
#    }

puts JSON.pretty_generate(hash, space: "\t")
# => {
#      "name":  "tanaka",
#      "age": 19
#    }
```

- **SEE** [JSON?.generate](../../../method/JSON/m/generate.md)
