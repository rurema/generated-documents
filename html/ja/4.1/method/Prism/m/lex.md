# Prism?.lex

### module_function def lex(source, **options) -> Prism::LexResult

`source` を字句解析し、[Prism::LexResult](../../../class/Prism=3a=3aLexResult.md) のインスタンスを返します。
`value` は [Prism::Token](../../../class/Prism=3a=3aToken.md) の配列です。以前の `[トークン, 状態]` という形式との互換性のため、[`Token#[]`](../../../method/Prism=3a=3aToken/i/=5b=5d.md) と [Prism::Token#first](../../../method/Prism=3a=3aToken/i/first.md) が用意されています。オプションは [Prism?.parse](../../../method/Prism/m/parse.md) と同じです。

- **param** `source` -- 解析する Ruby プログラムの文字列を指定します。

- **param** `options` -- [Prism?.parse](../../../method/Prism/m/parse.md) を参照してください。

```ruby title="例"
require "prism"

result = Prism.lex("1 + 2")
p result.class   # => Prism::LexResult
result.value.each { |token| p [token.type, token.value] }
# => [:INTEGER, "1"]
# => [:PLUS, "+"]
# => [:INTEGER, "2"]
# => [:EOF, ""]
```

- **SEE** [Prism?.parse](../../../method/Prism/m/parse.md), [Ripper](../../../class/Ripper.md)
