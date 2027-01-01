# Delegator#methods

### def methods(all = true) -> [Symbol]

そのオブジェクトに対して呼び出せるメソッド名の一覧を返します。
このメソッドは public メソッドおよび protected メソッドの名前を返します。

- **param** `all` -- 偽を指定すると、[Delegator#__getobj__](../../../method/Delegator/i/__getobj__.md) が返すオブジェクトと self の特異メソッド名だけを返します。

- **SEE** [Object#methods](../../../method/Object/i/methods.md)
