# Ractor.make_shareable

### def Ractor.make_shareable(obj, copy: false) -> object

obj が shareable になるよう変換します。

obj が shareable でない場合、obj と obj が参照する shareable でないオブジェクトをすべて freeze します。

- **param** `obj` -- Shareable にしたいオブジェクトを指定します。
- **param** `copy` -- true の場合、obj を変更する代わりに obj のコピーを作成し shareable にします。
- **raise** `Ractor::Error` -- obj が [IO](../../../class/IO.md) のインスタンスである場合に発生します。
- **raise** `Ractor::IsolationError` -- obj が [Method#to_proc](../../../method/Method/i/to_proc.md) の作った [Proc](../../../class/Proc.md) で、そのメソッドのレシーバが shareable でない場合に発生します。
