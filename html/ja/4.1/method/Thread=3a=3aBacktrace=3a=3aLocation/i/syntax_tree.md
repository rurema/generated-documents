# Thread::Backtrace::Location#syntax_tree

### def syntax_tree -> Ruby::Prism::Node | RubyVM::AbstractSyntaxTree::Node | nil

`self` が表すフレームに対応する抽象構文木(AST)のノードを、ソースファイルを再度パースし直すことで返します。

ノードを確実に取得できない場合に nil を返す条件については [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md) を参照してください。

このメソッドは実験的なもので、予告なく変更される可能性があります。

```ruby title="例"
node = -> { caller_locations(0, 1)[0] }.call.syntax_tree
p node.is_a?(Ruby::Prism::CallNode) # => true
p node.name                        # => :caller_locations
```

- **SEE** [Thread::Backtrace::Location#source_range](../../../method/Thread=3a=3aBacktrace=3a=3aLocation/i/source_range.md), [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md)
