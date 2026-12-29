# JSON?.parse!

### module_function def parse!(source, **options) -> object

与えられた JSON 形式の文字列を Ruby オブジェクトに変換して返します。

[JSON?.parse](../../../method/JSON/m/parse.md) よりも危険なデフォルト値が指定されているので信頼できる文字列のみを入力として使用するようにしてください。

オプションはキーワード引数で指定します。

- **param** `source` -- JSON 形式の文字列を指定します。

- **param** `options` -- オプションをキーワード引数で指定します。
       指定可能なオプションは以下の通りです。

- **`:max_nesting`**:
  入れ子になっているデータの最大の深さを指定します。
  数値を指定すると深さのチェックを行います。偽を指定すると深さのチェックを行いません。
  デフォルトは偽です。
  負の数を指定すると [ArgumentError](../../../class/ArgumentError.md) が発生します。
- **`:allow_nan`**:
  真を指定すると [rfc:4627] を無視してパース時に [JSON::NaN](../../../method/JSON/c/NaN.md), [JSON::Infinity](../../../method/JSON/c/Infinity.md),
  [JSON::MinusInfinity](../../../method/JSON/c/MinusInfinity.md) を許可するようになります。デフォルトは真です。

このほかに [JSON?.parse](../../../method/JSON/m/parse.md) と同じオプションを指定できます。

  ```ruby title="例"
  require "json"

  json_text = "[1,2,{\"name\":\"tanaka\",\"age\":19}, NaN]"
  JSON.parse!(json_text)
  # => [1, 2, {"name" => "tanaka", "age" => 19}, NaN]

  JSON.parse!(json_text, symbolize_names: true)
  # => [1, 2, {name: "tanaka", age: 19}, NaN]

  JSON.parse(json_text) # => unexpected token at 'NaN]' (JSON::ParserError)
  ```

- **raise** `ArgumentError` -- オプションのハッシュを位置引数で渡した場合や、未知のキーワードを指定した場合に発生します。

- **SEE** [JSON::Parser#parse](../../../method/JSON=3a=3aParser/i/parse.md)
