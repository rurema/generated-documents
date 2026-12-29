# Prism::Node#find_all

### def find_all {|node| ... } -> [Prism::Node]

[Prism::Node#breadth_first_search_all](../../../method/Prism=3a=3aNode/i/breadth_first_search_all.md) の別名です。

### ノードクラスの一覧 {#node_classes}

prism の各ノードクラス(`Prism::Node` のサブクラス)と、そのフィールド(子ノードや値を取得するアクセサ)の名前の一覧です。
prism の `config.yml`(3.3= prism 0.19.0・3.4= 1.2.0・4.0= 1.7.0・4.1= 2.1.0)から機械的に生成しています。
フィールドの構成が版によって異なるノードは、版ごとに行を分けています。各フィールドの意味は公式ドキュメントを参照してください。
Ruby 4.1 で名前が変わったフィールド(`InNode` の `in_loc`・`then_loc` など)は、以前の名前のメソッドでも参照できます。

| ノードクラス | フィールド |
|--------------|------------|
| `AliasGlobalVariableNode` | `new_name`, `old_name`, `keyword_loc` |
| `AliasMethodNode` | `new_name`, `old_name`, `keyword_loc` |
| `AlternationPatternNode` | `left`, `right`, `operator_loc` |
| `AndNode` | `left`, `right`, `operator_loc` |
| `ArgumentsNode` | `arguments` |
| `ArrayNode` | `elements`, `opening_loc`, `closing_loc` |
| `ArrayPatternNode` | `constant`, `requireds`, `rest`, `posts`, `opening_loc`, `closing_loc` |
| `AssocNode` | `key`, `value`, `operator_loc` |
| `AssocSplatNode` | `value`, `operator_loc` |
| `BackReferenceReadNode` | `name` |
| `BeginNode` | `begin_keyword_loc`, `statements`, `rescue_clause`, `else_clause`, `ensure_clause`, `end_keyword_loc` |
| `BlockArgumentNode` | `expression`, `operator_loc` |
| `BlockLocalVariableNode` | `name` |
| `BlockNode` | `locals`, `parameters`, `body`, `opening_loc`, `closing_loc` |
| `BlockParameterNode` | `name`, `name_loc`, `operator_loc` |
| `BlockParametersNode` | `parameters`, `locals`, `opening_loc`, `closing_loc` |
| `BreakNode` | `arguments`, `keyword_loc` |
| `CallAndWriteNode` | `receiver`, `call_operator_loc`, `message_loc`, `read_name`, `write_name`, `operator_loc`, `value` |
| `CallNode` | `receiver`, `call_operator_loc`, `name`, `message_loc`, `opening_loc`, `arguments`, `closing_loc`, `equal_loc`, `block` |
| `CallOperatorWriteNode` | `receiver`, `call_operator_loc`, `message_loc`, `read_name`, `write_name`, `binary_operator`, `binary_operator_loc`, `value` |
| `CallOrWriteNode` | `receiver`, `call_operator_loc`, `message_loc`, `read_name`, `write_name`, `operator_loc`, `value` |
| `CallTargetNode` | `receiver`, `call_operator_loc`, `name`, `message_loc` |
| `CapturePatternNode` | `value`, `target`, `operator_loc` |
| `CaseMatchNode` | `predicate`, `conditions`, `else_clause`, `case_keyword_loc`, `end_keyword_loc` |
| `CaseNode` | `predicate`, `conditions`, `else_clause`, `case_keyword_loc`, `end_keyword_loc` |
| `ClassNode` | `locals`, `class_keyword_loc`, `constant_path`, `inheritance_operator_loc`, `superclass`, `body`, `end_keyword_loc`, `name` |
| `ClassVariableAndWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `ClassVariableOperatorWriteNode` | `name`, `name_loc`, `binary_operator_loc`, `value`, `binary_operator` |
| `ClassVariableOrWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `ClassVariableReadNode` | `name` |
| `ClassVariableTargetNode` | `name` |
| `ClassVariableWriteNode` | `name`, `name_loc`, `value`, `operator_loc` |
| `ConstantAndWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `ConstantOperatorWriteNode` | `name`, `name_loc`, `binary_operator_loc`, `value`, `binary_operator` |
| `ConstantOrWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `ConstantPathAndWriteNode` | `target`, `operator_loc`, `value` |
| `ConstantPathNode` | `parent`, `name`, `delimiter_loc`, `name_loc` |
| `ConstantPathOperatorWriteNode` | `target`, `binary_operator_loc`, `value`, `binary_operator` |
| `ConstantPathOrWriteNode` | `target`, `operator_loc`, `value` |
| `ConstantPathTargetNode` | `parent`, `name`, `delimiter_loc`, `name_loc` |
| `ConstantPathWriteNode` | `target`, `operator_loc`, `value` |
| `ConstantReadNode` | `name` |
| `ConstantTargetNode` | `name` |
| `ConstantWriteNode` | `name`, `name_loc`, `value`, `operator_loc` |
| `DefNode` | `name`, `name_loc`, `receiver`, `parameters`, `body`, `locals`, `def_keyword_loc`, `operator_loc`, `lparen_loc`, `rparen_loc`, `equal_loc`, `end_keyword_loc` |
| `DefinedNode` | `lparen_loc`, `value`, `rparen_loc`, `keyword_loc` |
| `ElseNode` | `else_keyword_loc`, `statements`, `end_keyword_loc` |
| `EmbeddedStatementsNode` | `opening_loc`, `statements`, `closing_loc` |
| `EmbeddedVariableNode` | `operator_loc`, `variable` |
| `EnsureNode` | `ensure_keyword_loc`, `statements`, `end_keyword_loc` |
| `ErrorRecoveryNode` | `unexpected` |
| `FalseNode` | (なし) |
| `FindPatternNode` | `constant`, `left`, `requireds`, `right`, `opening_loc`, `closing_loc` |
| `FlipFlopNode` | `left`, `right`, `operator_loc` |
| `FloatNode` | `value` |
| `ForNode` | `index`, `collection`, `statements`, `for_keyword_loc`, `in_keyword_loc`, `do_keyword_loc`, `end_keyword_loc` |
| `ForwardingArgumentsNode` | (なし) |
| `ForwardingParameterNode` | (なし) |
| `ForwardingSuperNode` | `keyword_loc`, `block` |
| `GlobalVariableAndWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `GlobalVariableOperatorWriteNode` | `name`, `name_loc`, `binary_operator_loc`, `value`, `binary_operator` |
| `GlobalVariableOrWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `GlobalVariableReadNode` | `name` |
| `GlobalVariableTargetNode` | `name` |
| `GlobalVariableWriteNode` | `name`, `name_loc`, `value`, `operator_loc` |
| `HashNode` | `opening_loc`, `elements`, `closing_loc` |
| `HashPatternNode` | `constant`, `elements`, `rest`, `opening_loc`, `closing_loc` |
| `IfNode` | `if_keyword_loc`, `predicate`, `then_keyword_loc`, `statements`, `subsequent`, `end_keyword_loc` |
| `ImaginaryNode` | `numeric` |
| `ImplicitNode` | `value` |
| `ImplicitRestNode` | (なし) |
| `InNode` | `pattern`, `statements`, `in_keyword_loc`, `then_keyword_loc` |
| `IndexAndWriteNode` | `receiver`, `call_operator_loc`, `opening_loc`, `arguments`, `closing_loc`, `block`, `operator_loc`, `value` |
| `IndexOperatorWriteNode` | `receiver`, `call_operator_loc`, `opening_loc`, `arguments`, `closing_loc`, `block`, `binary_operator`, `binary_operator_loc`, `value` |
| `IndexOrWriteNode` | `receiver`, `call_operator_loc`, `opening_loc`, `arguments`, `closing_loc`, `block`, `operator_loc`, `value` |
| `IndexTargetNode` | `receiver`, `opening_loc`, `arguments`, `closing_loc`, `block` |
| `InstanceVariableAndWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `InstanceVariableOperatorWriteNode` | `name`, `name_loc`, `binary_operator_loc`, `value`, `binary_operator` |
| `InstanceVariableOrWriteNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `InstanceVariableReadNode` | `name` |
| `InstanceVariableTargetNode` | `name` |
| `InstanceVariableWriteNode` | `name`, `name_loc`, `value`, `operator_loc` |
| `IntegerNode` | `value` |
| `InterpolatedMatchLastLineNode` | `opening_loc`, `parts`, `closing_loc` |
| `InterpolatedRegularExpressionNode` | `opening_loc`, `parts`, `closing_loc` |
| `InterpolatedStringNode` | `opening_loc`, `parts`, `closing_loc` |
| `InterpolatedSymbolNode` | `opening_loc`, `parts`, `closing_loc` |
| `InterpolatedXStringNode` | `opening_loc`, `parts`, `closing_loc` |
| `ItLocalVariableReadNode` | (なし) |
| `ItParametersNode` | (なし) |
| `KeywordHashNode` | `elements` |
| `KeywordRestParameterNode` | `name`, `name_loc`, `operator_loc` |
| `LambdaNode` | `locals`, `operator_loc`, `opening_loc`, `closing_loc`, `parameters`, `body` |
| `LocalVariableAndWriteNode` | `name_loc`, `operator_loc`, `value`, `name`, `depth` |
| `LocalVariableOperatorWriteNode` | `name_loc`, `binary_operator_loc`, `value`, `name`, `binary_operator`, `depth` |
| `LocalVariableOrWriteNode` | `name_loc`, `operator_loc`, `value`, `name`, `depth` |
| `LocalVariableReadNode` | `name`, `depth` |
| `LocalVariableTargetNode` | `name`, `depth` |
| `LocalVariableWriteNode` | `name`, `depth`, `name_loc`, `value`, `operator_loc` |
| `MatchLastLineNode` | `opening_loc`, `content_loc`, `closing_loc`, `unescaped` |
| `MatchPredicateNode` | `value`, `pattern`, `keyword_loc` |
| `MatchRequiredNode` | `value`, `pattern`, `operator_loc` |
| `MatchWriteNode` | `call`, `targets` |
| `ModuleNode` | `locals`, `module_keyword_loc`, `constant_path`, `body`, `end_keyword_loc`, `name` |
| `MultiTargetNode` | `lefts`, `rest`, `rights`, `lparen_loc`, `rparen_loc` |
| `MultiWriteNode` | `lefts`, `rest`, `rights`, `lparen_loc`, `rparen_loc`, `operator_loc`, `value` |
| `NextNode` | `arguments`, `keyword_loc` |
| `NilNode` | (なし) |
| `NoBlockParameterNode` | `operator_loc`, `keyword_loc` |
| `NoKeywordsParameterNode` | `operator_loc`, `keyword_loc` |
| `NumberedParametersNode` | `maximum` |
| `NumberedReferenceReadNode` | `number` |
| `OptionalKeywordParameterNode` | `name`, `name_loc`, `value` |
| `OptionalParameterNode` | `name`, `name_loc`, `operator_loc`, `value` |
| `OrNode` | `left`, `right`, `operator_loc` |
| `ParametersNode` | `requireds`, `optionals`, `rest`, `posts`, `keywords`, `keyword_rest`, `block` |
| `ParenthesesNode` | `body`, `opening_loc`, `closing_loc` |
| `PinnedExpressionNode` | `expression`, `operator_loc`, `lparen_loc`, `rparen_loc` |
| `PinnedVariableNode` | `variable`, `operator_loc` |
| `PostExecutionNode` | `statements`, `keyword_loc`, `opening_loc`, `closing_loc` |
| `PreExecutionNode` | `statements`, `keyword_loc`, `opening_loc`, `closing_loc` |
| `ProgramNode` | `locals`, `statements` |
| `RangeNode` | `left`, `right`, `operator_loc` |
| `RationalNode` | `numerator`, `denominator` |
| `RedoNode` | (なし) |
| `RegularExpressionNode` | `opening_loc`, `content_loc`, `closing_loc`, `unescaped` |
| `RequiredKeywordParameterNode` | `name`, `name_loc` |
| `RequiredParameterNode` | `name` |
| `RescueModifierNode` | `expression`, `keyword_loc`, `rescue_expression` |
| `RescueNode` | `keyword_loc`, `exceptions`, `operator_loc`, `reference`, `then_keyword_loc`, `statements`, `subsequent` |
| `RestParameterNode` | `name`, `name_loc`, `operator_loc` |
| `RetryNode` | (なし) |
| `ReturnNode` | `keyword_loc`, `arguments` |
| `SelfNode` | (なし) |
| `ShareableConstantNode` | `write` |
| `SingletonClassNode` | `locals`, `class_keyword_loc`, `operator_loc`, `expression`, `body`, `end_keyword_loc` |
| `SourceEncodingNode` | (なし) |
| `SourceFileNode` | `filepath` |
| `SourceLineNode` | (なし) |
| `SplatNode` | `operator_loc`, `expression` |
| `StatementsNode` | `body` |
| `StringNode` | `opening_loc`, `content_loc`, `closing_loc`, `unescaped` |
| `SuperNode` | `keyword_loc`, `lparen_loc`, `arguments`, `rparen_loc`, `block` |
| `SymbolNode` | `opening_loc`, `content_loc`, `closing_loc`, `unescaped` |
| `TrueNode` | (なし) |
| `UndefNode` | `names`, `keyword_loc` |
| `UnlessNode` | `unless_keyword_loc`, `predicate`, `then_keyword_loc`, `statements`, `else_clause`, `end_keyword_loc` |
| `UntilNode` | `until_keyword_loc`, `do_keyword_loc`, `end_keyword_loc`, `predicate`, `statements` |
| `WhenNode` | `when_keyword_loc`, `conditions`, `then_keyword_loc`, `statements` |
| `WhileNode` | `while_keyword_loc`, `do_keyword_loc`, `end_keyword_loc`, `predicate`, `statements` |
| `XStringNode` | `opening_loc`, `content_loc`, `closing_loc`, `unescaped` |
| `YieldNode` | `keyword_loc`, `lparen_loc`, `arguments`, `rparen_loc` |
