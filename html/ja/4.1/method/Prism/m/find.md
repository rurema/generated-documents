# Prism?.find

### module_function def find(callable) -> Prism::Node | nil

`callable` に対応する構文木のノードを返します。

`callable` が定義されているファイルを解析し直し、その中から対応するノードを探します。
CRuby では、実行中のインタプリタのパーサと構文木の構造の版が一致する場合(`Ruby::Prism::AST_VERSION` と `Prism::AST_VERSION` が等しい場合)は [Prism::Node#node_id](../../../method/Prism=3a=3aNode/i/node_id.md) を使い、一致しない場合はソースコード上の範囲を使って対応するノードを特定します。
それ以外の実装では、ソースコード上の範囲や行番号で照合します。
ファイルが読めない場合、読み込んだ後にファイルが変更されている場合、対応するノードが見つからない場合は nil を返します。

返すのはこのライブラリのノードです。[Method#syntax_tree](../../../method/Method/i/syntax_tree.md) などが返す [Ruby::Prism](../../../class/Ruby=3a=3aPrism.md) のノードとはクラスが異なります。

- **param** `callable` -- 対応するノードを探したい [Method](../../../class/Method.md)・[UnboundMethod](../../../class/UnboundMethod.md)・[Proc](../../../class/Proc.md)・[Thread::Backtrace::Location](../../../class/Thread=3a=3aBacktrace=3a=3aLocation.md) のいずれかを指定します。
- **raise** `ArgumentError` -- `callable` が上記のいずれでもない場合に発生します。
