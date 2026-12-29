# RubyVM::InstructionSequence#syntax_tree

### def syntax_tree -> Ruby::Prism::Node | RubyVM::AbstractSyntaxTree::Node | nil

`self` のコンパイル元になった抽象構文木(AST)のノードを、コンパイルに使ったのと同じパーサでソースを再度パースし直すことで返します。

デフォルトの prism でコンパイルされていれば [Ruby::Prism](../../../class/Ruby=3a=3aPrism.md) のノード(`Ruby::Prism::Node` のサブクラス)を、`parse.y` でコンパイルされていれば [RubyVM::AbstractSyntaxTree::Node](../../../class/RubyVM=3a=3aAbstractSyntaxTree=3a=3aNode.md) を返します。

以下のように、ノードを確実に取得できない場合は nil を返します。

- ソースを利用できない場合(文字列からコンパイルした場合や、`RubyVM.keep_script_lines` を有効にせずに eval したコードなど)
- コンパイルしたあとにソースファイルが変更されている場合

返されるノードは prism gem のノードではなく、インタプリタに組み込まれた [Ruby::Prism](../../../class/Ruby=3a=3aPrism.md) のノードです。そのため、インストールされている prism gem のバージョンにかかわらず、返される構文木は実行中のコードに対応します。

このメソッドは実験的なもので、予告なく変更される可能性があります。

```ruby title="例"
# /tmp/hello.rb
puts "hello, world"

iseq = RubyVM::InstructionSequence.compile_file("/tmp/hello.rb")
p iseq.syntax_tree.type # => :program_node

# 文字列からコンパイルした場合はソースを再度読み込めないので nil
p RubyVM::InstructionSequence.compile("1 + 2").syntax_tree # => nil
```

- **SEE** [RubyVM::InstructionSequence#node_id](../../../method/RubyVM=3a=3aInstructionSequence/i/node_id.md), [RubyVM::InstructionSequence#source_hash](../../../method/RubyVM=3a=3aInstructionSequence/i/source_hash.md), [Proc#syntax_tree](../../../method/Proc/i/syntax_tree.md)
