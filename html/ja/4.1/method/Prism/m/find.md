# Prism?.find

### module_function def find(callable) -> Prism::Node | nil

`callable` に対応する構文木のノードを返します。

CRuby では [Prism::Node#node_id](../../../method/Prism=3a=3aNode/i/node_id.md) を使って正確に対応するノードを特定します。それ以外の実装では、ソースコード上の行番号によるベストエフォートの照合にフォールバックします。対応するノードが見つからない場合は nil を返します。

- **param** `callable` -- 対応するノードを探したい [Method](../../../class/Method.md)・[UnboundMethod](../../../class/UnboundMethod.md)・[Proc](../../../class/Proc.md)・[Thread::Backtrace::Location](../../../class/Thread=3a=3aBacktrace=3a=3aLocation.md) のいずれかを指定します。
- **raise** `ArgumentError` -- `callable` が上記のいずれでもない場合に発生します。
