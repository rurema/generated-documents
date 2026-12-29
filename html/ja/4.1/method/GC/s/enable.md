# GC.enable

### def GC.enable -> bool

ガーベージコレクトを許可します。

前回の禁止状態を返します(禁止されていたなら true, GC が有効であったなら、
false)。

Ruby 4.1 から、デフォルトの GC は [Ractor](../../../class/Ractor.md) ごとに動作し、禁止状態も Ractor ごとに保持されます。
このメソッドは呼び出した Ractor の禁止だけを解除し、別の Ractor が [GC.disable](../../../method/GC/s/disable.md) で行った禁止は上書きしません。
そのため、別の Ractor が禁止している間は、このメソッドを呼び出しても自動 GC は再開しません。

- **SEE** [GC.disable](../../../method/GC/s/disable.md)

```ruby title="例"
p GC.disable # => false
p GC.enable  # => true
p GC.enable  # => false
```
