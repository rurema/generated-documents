# Prism::Node#deconstruct_keys

### def deconstruct_keys(keys) -> Hash

パターンマッチのハッシュパターン(`case node; in {value:}`)で使われます。ノードの各フィールドをキーに持つハッシュを返します。

位置情報のフィールド(`content_loc` など)は、末尾の `_loc` を除いた名前(`content` など)で、その位置に対応するソースコードの文字列も取り出せます(同じ名前のフィールドが別にある場合を除きます)。位置情報が存在しない場合は nil になります。

- **param** `keys` -- 取り出したいキーの配列。すべて取り出す場合は
       nil を指定します。


```ruby title="例"
require "prism"

node = Prism.parse('"foo"').value.statements.body[0]
case node
in {opening:, content:}
  p [opening, content]
end
# => ["\"", "foo"]
```
