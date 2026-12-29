# JSON?.load

### module_function def load(source, proc = nil, allow_blank: true, **options) -> object

与えられた JSON 形式の文字列を Ruby オブジェクトとしてロードして返します。

[JSON?.parse](../../../method/JSON/m/parse.md) との違いは、load は信頼できる入力源を読み込むための簡易メソッドである点です。
source には JSON 形式の文字列だけでなく、to_str, to_io, read のいずれかに応答するオブジェクト
(File などの IO や、パスを表すオブジェクトなど) も指定でき、その内容を読み込んだ上で内部的に [JSON?.parse](../../../method/JSON/m/parse.md) を呼び出します。

proc として手続きオブジェクトが与えられた場合は、読み込んだオブジェクトを引数にその手続きを呼び出します。

オプションはキーワード引数で指定します。
`proc` の位置にハッシュを渡してもオプションとしては扱われず、[Hash#to_proc](../../../method/Hash/i/to_proc.md) で変換した手続きとして各値に適用されます。

```ruby
require 'json'
  
str=<<JSON
[1,2,3]
JSON
  
p JSON.load(str) # => [1,2,3]
p JSON.load(str, proc{|v| p v }) # => [1,2,3]
# 以下が表示される
# 1
# 2
# 3
# [1,2,3]
  
str=<<JSON
{ "a":1, "b":2, "c":3 }
JSON
  
p JSON.load(str) # => {"a" => 1, "b" => 2, "c" => 3}
p JSON.load(str, proc{|v| p v }) # => {"a" => 1, "b" => 2, "c" => 3}
# 以下が表示される
# "a"
# 1
# "b"
# 2
# "c"
# 3
# {"a" => 1, "b" => 2, "c" => 3}
```

- **param** `source` -- JSON 形式の文字列を指定します。他には、to_str, to_io, read メソッドを持つオブジェクトも指定可能です。

- **param** `proc` -- [Proc](../../../class/Proc.md) オブジェクトを指定します。

- **param** `allow_blank` -- 真を指定すると、`source` が nil または空文字列の場合に nil を返します。
           偽を指定すると、`source` が nil の場合は [TypeError](../../../class/TypeError.md) が、
           空文字列の場合は [JSON::ParserError](../../../class/JSON=3a=3aParserError.md) が発生します。デフォルトは真です。

- **param** `options` -- その他のオプションをキーワード引数で指定します。指定可能なオプションは以下の通りです。

- **`:max_nesting`**:
  入れ子になっているデータの最大の深さを指定します。
  偽を指定すると深さのチェックを行いません。
  デフォルトは 100 です。
  負の数を指定すると [ArgumentError](../../../class/ArgumentError.md) が発生します。
- **`:allow_nan`**:
  真を指定した場合、[JSON::NaN](../../../method/JSON/c/NaN.md), [JSON::Infinity](../../../method/JSON/c/Infinity.md),
  [JSON::MinusInfinity](../../../method/JSON/c/MinusInfinity.md) を生成することを許すようになります。
  偽を指定した場合、これらの値を生成しようとすると例外が発生します。デフォルトは真です。
- **`:symbolize_names`**:
  真を指定するとハッシュのキーを文字列ではなくシンボルにします。デフォルトは偽です。

- **raise** `ArgumentError` -- オプションのハッシュを位置引数で渡した場合や、未知のキーワードを指定した場合に発生します。
