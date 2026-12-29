# Prism::LexResult#value

### def value -> Array

字句解析の結果を、[Prism::Token](../../../class/Prism=3a=3aToken.md) のインスタンスの配列で返します。

以前の形式との互換性のため、直前からの字句解析器の状態を表す整数は [`Token#[]`](../../../method/Prism=3a=3aToken/i/=5b=5d.md) に 1 を指定して得られます。

```ruby title="例"
require "prism"

result = Prism.lex("1 + 2")
p result.value.map(&:type)
# => [:INTEGER, :PLUS, :INTEGER, :EOF]
```
