# Ractor.select

### def Ractor.select(*ports, timeout: nil) -> [object, object] | nil

引数で指定した Ractor または [Ractor::Port](../../../class/Ractor=3a=3aPort.md) のいずれかが受信可能になるまで待ち、受信可能になったものと受信した値の配列を返します。

`timeout` を指定した場合、その秒数が経過しても受信可能になったものが無ければ nil を返します。

- **param** `ports` -- 待つ対象の [Ractor](../../../class/Ractor.md) または [Ractor::Port](../../../class/Ractor=3a=3aPort.md) を指定します。
- **param** `timeout` -- 待つ秒数を数値で指定します。nil の場合は、受信可能になるまで待ち続けます。
- **raise** `ArgumentError` -- `timeout` が負の場合や、待つ対象を 1 つも指定しなかった場合に発生します。
- **raise** `Ractor::ClosedError` -- 指定したポートのどれかが閉じられていて、受信できるメッセージが残っていない場合に発生します。他のポートにメッセージが届いていても発生します。待っている間に閉じられた場合も同様です。届いているメッセージは失われず、後で受信できます。

```ruby title="例: timeout を指定"
port = Ractor::Port.new
p Ractor.select(port, timeout: 0.1) # => nil
```

```ruby title="例: 閉じたポートを含む"
a = Ractor::Port.new
b = Ractor::Port.new
a << 1
b.close
Ractor.select(a, b) # ~> Ractor::ClosedError
p a.receive         # => 1
```
