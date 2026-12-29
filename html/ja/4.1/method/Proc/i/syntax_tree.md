# Proc#syntax_tree

### def syntax_tree -> Ruby::Prism::Node | RubyVM::AbstractSyntaxTree::Node | nil

`self` のコンパイル元になった抽象構文木(AST)のノードを、コンパイルに使ったのと同じパーサでソースを再度パースし直すことで返します。

ブロックから作られた `Proc` では、ブロック自身のノードではなく、そのブロックを持つ外側のノード(ブロック付きのメソッド呼び出しなど)を返します。

ノードを確実に取得できない場合に nil を返す条件については [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md) を参照してください。

このメソッドは実験的なもので、予告なく変更される可能性があります。

```ruby title="例"
node = -> { 42 }.syntax_tree
p node.is_a?(Ruby::Prism::LambdaNode) # => true

node = proc { 42 }.syntax_tree
p node.is_a?(Ruby::Prism::CallNode) # => true
```

- **SEE** [Proc#source_range](../../../method/Proc/i/source_range.md), [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md)
