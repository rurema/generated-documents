# RubyVM::InstructionSequence#source_hash

### def source_hash -> Integer | nil

`self` のコンパイル元になったソースのハッシュ値を返します。

ソースが不明な場合は nil を返します。

[RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md) は、この値を使って、再度パースし直したソースが元のソースから変わっていないかどうかを確認します。

```ruby title="例"
iseq = RubyVM::InstructionSequence.compile("x = 1")
p iseq.source_hash.is_a?(Integer) # => true
```

- **SEE** [RubyVM::InstructionSequence#node_id](../../../method/RubyVM=3a=3aInstructionSequence/i/node_id.md), [RubyVM::InstructionSequence#syntax_tree](../../../method/RubyVM=3a=3aInstructionSequence/i/syntax_tree.md)
