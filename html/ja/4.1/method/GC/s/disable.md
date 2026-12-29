# GC.disable

### def GC.disable -> bool

ガーベージコレクトを禁止します。

前回の禁止状態を返します(禁止されていたなら true, GC が有効であったなら、
false)。

Ruby 4.1 から、デフォルトの GC は [Ractor](../../../class/Ractor.md) ごとに動作し、このメソッドによる禁止状態も Ractor ごとに保持されます。返り値も呼び出した Ractor の禁止状態です。
どれかの Ractor が禁止している間は、全 Ractor の自動 GC が止まります。禁止したすべての Ractor が [GC.enable](../../../method/GC/s/enable.md) を呼び出すまで、自動 GC は再開しません。
ただし、禁止したまま終了した Ractor の分は解除されます。
ある Ractor で [GC.enable](../../../method/GC/s/enable.md) を呼び出しても、別の Ractor が行った禁止は上書きされません。


```ruby title="例"
p GC.disable # => false
p GC.disable # => true
```

- **SEE** [GC.enable](../../../method/GC/s/enable.md)
