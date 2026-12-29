# JSON::Parser.new

### def JSON::Parser.new(source, options => {}) -> JSON::Parser

パーサを初期化します。

第二引数のハッシュには以下のキーを指定できます。

- **`:max_nesting`**:
  データ構造のネストの深さの最大値を指定します。デフォルトは 100 です。
  チェックを無効にするにはゼロまたは偽を指定してください。
  負の数を指定すると [ArgumentError](../../../class/ArgumentError.md) が発生します。
- **`:allow_nan`**:
  真を指定すると [rfc:4627] を無視して NaN, Infinity, -Infinity をパースエラーにしません。
  デフォルトは偽です。
- **`:object_class`**:
  JSON のオブジェクトを変換するクラスを指定します。デフォルトは [Hash](../../../class/Hash.md) です。
- **`:array_class`**:
  JSON の配列を変換するクラスを指定します。デフォルトは [Array](../../../class/Array.md) です。

このほかに [JSON?.parse](../../../method/JSON/m/parse.md) と同じオプションを指定できます。

- **param** `source` -- パーサの元となる文字列を指定します。

- **param** `options` -- オプションを指定するためのハッシュです。

- **raise** `ArgumentError` -- 未知のキーワードを指定した場合に発生します。


```ruby title="例"
require 'json'

parser = JSON::Parser.new(DATA.read)
print parser.source

# => {
# =>   "Tanaka": {
# =>     "name":"tanaka",
# =>     "age":20
# =>   },
# =>   "Suzuki": {
# =>     "name":"suzuki",
# =>     "age":25
# =>   }
# => }

__END__
{
  "Tanaka": {
    "name":"tanaka",
    "age":20
  },
  "Suzuki": {
    "name":"suzuki",
    "age":25
  }
}
```

```ruby title="例 object_class を指定する"
require 'json'

class Person
  attr_accessor :name, :age

  def []=(key, value)
    instance_variable_set("@#{key}", value)
  end
end

parser = JSON::Parser.new(DATA.read, object_class: Person)
person = parser.parse
person.class # => Person
person.name  # => "tanaka"
person.age   # => 20

__END__
{
  "name":"tanaka",
  "age":20
}
```
