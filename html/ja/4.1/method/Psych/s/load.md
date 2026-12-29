# Psych.load

### def Psych.load(yaml, permitted_classes: [Symbol], permitted_symbols: [], aliases: false, filename: nil, fallback: nil, symbolize_names: false, freeze: false, strict_integer: false, parse_symbols: true) -> object

YAML ドキュメントを Ruby のデータ構造(オブジェクト)に変換します。

入力に複数のドキュメントが含まれている場合は、先頭のものを変換して返します。

[Psych.safe_load](../../../method/Psych/s/safe_load.md) と同様に、デフォルトでは限られたクラスのオブジェクトにしか変換しません。[Psych.safe_load](../../../method/Psych/s/safe_load.md) との違いは、デフォルトで [Symbol](../../../class/Symbol.md) も許可されていることだけです。

`yaml` に許可されていないクラスが含まれていた場合は、[Psych::DisallowedClass](../../../class/Psych=3a=3aDisallowedClass.md) 例外が発生します。変換を許可するクラスは、キーワード引数 `permitted_classes` で指定します。`permitted_classes` を指定した場合、[Symbol](../../../class/Symbol.md) は `permitted_classes` に含めない限り許可されません。

```ruby title="permitted_classes: に Date を渡した例"
require 'psych'
require 'date'

yaml = "--- 2024-01-01"
begin
  Psych.load(yaml)
rescue Psych::DisallowedClass => e
  p e.message  # => "Tried to load unspecified class: Date"
end
p Psych.load(yaml, permitted_classes: [Date]) == Date.new(2024, 1, 1)  # => true
```

`yaml` がエイリアスを含んでいてキーワード引数 `aliases` が false の時、[Psych::BadAlias](../../../class/Psych=3a=3aBadAlias.md) 例外が発生します。

`yaml` が [String](../../../class/String.md) や [Hash](../../../class/Hash.md) のオブジェクトにインスタンス変数を設定する内容の場合は、そのクラスを `permitted_classes` に含めていないと [Psych::DisallowedInstanceVariables](../../../class/Psych=3a=3aDisallowedInstanceVariables.md) 例外が発生します。

クラスを制限せずに変換するには [Psych.unsafe_load](../../../method/Psych/s/unsafe_load.md) を使います。

`filename` はパース中に発生した例外のメッセージに用います。

- **param** `yaml` -- YAML ドキュメント(文字列 or [IO](../../../class/IO.md) オブジェクト)
- **param** `permitted_classes` -- 読み込みを許可するクラスの配列。デフォルトは [Symbol](../../../class/Symbol.md) だけを含む配列です。
- **param** `permitted_symbols` -- 引数 `permitted_classes` に [Symbol](../../../class/Symbol.md) を含む場合に読み込みを許可する [Symbol](../../../class/Symbol.md) の配列。
                         省略した場合は全ての [Symbol](../../../class/Symbol.md) を許可します。
- **param** `aliases` -- エイリアスの読み込みを許可するかどうか。
- **param** `filename` -- [Psych::SyntaxError](../../../class/Psych=3a=3aSyntaxError.md) 発生時にファイル名として表示する文字列。
- **param** `fallback` -- 引数 `yaml` に空のYAMLを指定した場合の戻り値を指定します。デフォルトは nil です。
- **param** `symbolize_names` -- ハッシュ(YAMLの仕様では正確にはマッピング)のキーを [Symbol](../../../class/Symbol.md) に変換するかどうかを指定します。
                       true を指定した場合は変換します。デフォルトでは文字列に変換されます。
- **param** `freeze` -- true を指定すると再帰的に [Object#freeze](../../../method/Object/i/freeze.md) されたオブジェクトを返します。
              デフォルトは false です。
- **param** `strict_integer` -- true を指定すると、"1,000" のようなカンマを含む数値を [Integer](../../../class/Integer.md) に変換せず、文字列として返します。デフォルトは false です。
- **param** `parse_symbols` -- false を指定すると、":foo" のような文字列を [Symbol](../../../class/Symbol.md) に変換せず、文字列として返します。デフォルトは true です。
- **raise** `Psych::SyntaxError` -- YAMLドキュメントに文法エラーが発見されたときに発生します
- **raise** `Psych::DisallowedClass` -- `yaml` に `permitted_classes` で許可されていないクラスが含まれていたときに発生します
- **raise** `Psych::BadAlias` -- `yaml` がエイリアスを含んでいて `aliases` が false のときに発生します
- **raise** `Psych::DisallowedInstanceVariables` -- `yaml` が `permitted_classes` に含まれない [String](../../../class/String.md) や [Hash](../../../class/Hash.md) のオブジェクトにインスタンス変数を設定する内容のときに発生します
- **raise** `TypeError` -- `yaml` に nil を指定したときに発生します
- **SEE** [Psych.parse](../../../method/Psych/s/parse.md), [Psych.safe_load](../../../method/Psych/s/safe_load.md), [Psych.unsafe_load](../../../method/Psych/s/unsafe_load.md)

```ruby title="例"
require 'psych'

p Psych.load("--- a")         # => 'a'
p Psych.load("---\n - a\n - b") # => ['a', 'b']

begin
  Psych.load("--- `", filename: "file.txt")
rescue Psych::SyntaxError => ex
  p ex.file    # => 'file.txt'
  p ex.message # => "(file.txt): found character that cannot start any token while scanning for the next token at line 1 column 5"
end
```

キーワード引数 `symbolize_names` に true を指定した場合はハッシュのキーを [Symbol](../../../class/Symbol.md) に変換して返します。

```ruby title="例"
require 'psych'

p Psych.load("---\n foo: bar")                       # => {"foo" => "bar"}
p Psych.load("---\n foo: bar", symbolize_names: true)  # => {foo: "bar"}
```
