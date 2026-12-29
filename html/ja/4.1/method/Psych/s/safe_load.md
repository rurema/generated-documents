# Psych.safe_load

### def Psych.safe_load(yaml, permitted_classes: [], permitted_symbols: [], aliases: false, filename: nil, fallback: nil, symbolize_names: false, freeze: false, strict_integer: false, parse_symbols: true) -> object

安全に YAML フォーマットの文書を読み込み Ruby のオブジェクトを生成して返します。

デフォルトでは以下のクラスのオブジェクトしか変換しません。

- [TrueClass](../../../class/TrueClass.md)
- [FalseClass](../../../class/FalseClass.md)
- [NilClass](../../../class/NilClass.md)
- [Numeric](../../../class/Numeric.md)
- [String](../../../class/String.md)
- [Array](../../../class/Array.md)
- [Hash](../../../class/Hash.md)

再帰的なデータ構造はデフォルトでは許可されていません。

任意のクラスを許可するにはキーワード引数 `permitted_classes` を指定すると、そのクラスが追加されます。例えば [Date](../../../class/Date.md) クラスを許可するには以下のように書いてください:

```ruby title="permitted_classes: に Date を渡した例"
require 'psych'
require 'date'

Psych.safe_load(yaml, permitted_classes: [Date])
```

すると上のクラス一覧に加えて [Date](../../../class/Date.md) クラスが読み込まれます。

エイリアスはキーワード引数 `aliases` を指定することで明示的に許可できます。

```ruby title="aliases: true の例"
require 'psych'

x = []
x << x
yaml = Psych.dump x
Psych.safe_load yaml                # ~> Psych::AliasesNotEnabled
p Psych.safe_load yaml, aliases: true # => エイリアスが読み込まれる
```

`yaml` に許可されていないクラスが含まれていた場合は、
[Psych::DisallowedClass](../../../class/Psych=3a=3aDisallowedClass.md) 例外が発生します。

`yaml` がエイリアスを含んでいてキーワード引数 `aliases` が false の時、
[Psych::BadAlias](../../../class/Psych=3a=3aBadAlias.md) 例外が発生します。

`yaml` が [String](../../../class/String.md) や [Hash](../../../class/Hash.md) のオブジェクトにインスタンス変数を設定する内容の場合は、そのクラスを `permitted_classes` に含めていないと [Psych::DisallowedInstanceVariables](../../../class/Psych=3a=3aDisallowedInstanceVariables.md) 例外が発生します。

`permitted_classes` で許可したクラスのオブジェクトには、`yaml` の内容に従って任意のインスタンス変数が設定されます。新しいインスタンス変数名ごとに作られる [Symbol](../../../class/Symbol.md) はガベージコレクトされないため、信頼できない入力では、メモリ使用量が際限なく増えるおそれがあります。

```ruby title="インスタンス変数を含む YAML の例"
require 'psych'

yaml = <<~YAML
  --- !ruby/string
  str: hello
  "@foo": 1
YAML
Psych.safe_load(yaml) # ~> Psych::DisallowedInstanceVariables: Tried to set instance variables on unspecified class: String

str = Psych.safe_load(yaml, permitted_classes: [String])
p str                              # => "hello"
p str.instance_variable_get(:@foo) # => 1
```

`filename` はパース中に発生した例外のメッセージに用います。

キーワード引数 `symbolize_names` に true を指定した場合はハッシュのキーを [Symbol](../../../class/Symbol.md) に変換して返します。

```ruby title="symbolize_names: true の例"
require 'psych'

p Psych.safe_load("---\n foo: bar")                       # => {"foo" => "bar"}
p Psych.safe_load("---\n foo: bar", symbolize_names: true)  # => {foo: "bar"}
```

キーワード引数 `freeze` に true を指定した場合は再帰的に
[Object#freeze](../../../method/Object/i/freeze.md) したオブジェクトを返します。

```ruby title="freeze: true の例"
require "psych"

data = <<~EOS
aaa:
  bbb: [hoge]
EOS

yaml = Psych.load(data, freeze: true)
p yaml
# => {"aaa" => {"bbb" => ["hoge"]}}
p yaml.frozen?                        # = true
p yaml["aaa"].frozen?                 # = true
p yaml["aaa"]["bbb"].frozen?          # = true
p yaml["aaa"]["bbb"].first.frozen?    # = true
```

- **param** `yaml` -- YAML ドキュメント(文字列 or [IO](../../../class/IO.md) オブジェクト)
- **param** `permitted_classes` -- 追加で読み込みを許可するクラスの配列。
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
