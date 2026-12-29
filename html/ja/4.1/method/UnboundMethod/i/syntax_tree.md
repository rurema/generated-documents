# UnboundMethod#syntax_tree

### def syntax_tree -> Ruby::Prism::Node | RubyVM::AbstractSyntaxTree::Node | nil

このメソッドのコンパイル元になった抽象構文木(AST)のノードを、コンパイルに使ったのと同じパーサでソースを再度パースし直すことで返します。

Ruby で定義されていないメソッドに対しては nil を返します。ソースが変更されているなど、ノードを確実に取得できない場合に nil を返す他の条件については [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md) を参照してください。

このメソッドは実験的なもので、予告なく変更される可能性があります。

```ruby title="例"
def proc_ast_test_method = :ok

node = method(:proc_ast_test_method).unbind.syntax_tree
p node.type  # => :def_node
p node.slice # => "def proc_ast_test_method = :ok"
```

- **SEE** [UnboundMethod#source_range](../../../method/UnboundMethod/i/source_range.md), [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md)
