# RubyVM::InstructionSequence#node_id

### def node_id -> Integer

`self` のコンパイル元になった抽象構文木(AST)のノードの `node_id` を返します。

[RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md) は、この値と [RubyVM::InstructionSequence#source_hash](../../../method/RubyVM=3a=3aInstructionSequence/i/source_hash.md) を使って、再度パースし直したソースから対応するノードを探します。

```ruby title="例"
iseq = RubyVM::InstructionSequence.compile("1 + 2")
p iseq.node_id.is_a?(Integer) # => true
```

- **SEE** [RubyVM::InstructionSequence#source_hash](../../../method/RubyVM=3a=3aInstructionSequence/i/source_hash.md), [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md)
