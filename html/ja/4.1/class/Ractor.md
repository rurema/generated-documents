# class Ractor < Object

並列プログラミングの仕組みを提供するクラスです。

Ruby 4.1 から、クラスやモジュールを変更できるのは、それを作成した Ractor（owner）だけになりました。
メソッドの定義・削除、`alias`、可視性の変更、`include` / `prepend`、定数の定義・削除、クラス自身のインスタンス変数・クラス変数への書き込みなどを他の Ractor から行うと、[Ractor::IsolationError](../class/Ractor=3a=3aIsolationError.md) が発生します。読み取りは従来どおりできます。
また、他の Ractor が作成したクラスやモジュールを [Object#dup](../method/Object/i/dup.md) や [Object#clone](../method/Object/i/clone.md) で複製しようとしても [Ractor::IsolationError](../class/Ractor=3a=3aIsolationError.md) が発生します。
起動時や main Ractor で定義されたクラス（require したライブラリのものを含む）の owner は main Ractor なので、main 以外の Ractor からは変更できません。
一方、Ractor が自分で作成したクラスは、shareable でない定数・インスタンス変数・クラス変数も含めて自由に使えます。[feature:22226]

クラス変数は、Ruby 4.1 から、値が shareable であれば main 以外の Ractor からも読めます。
他の Ractor が作成したクラスの、shareable でないクラス変数を読むと [Ractor::IsolationError](../class/Ractor=3a=3aIsolationError.md) が発生します。[feature:21942]

```ruby title="例: クラス変数の読み取り"
class Config
  @@port = 80
  @@host = +"localhost"
  def self.port = @@port
  def self.host = @@host
end

p Ractor.new { Config.port }.value # => 80
Ractor.new { Config.host }.value   # ~> Ractor::RemoteError
```

`Config.host` を呼んだ Ractor では `can not read non-shareable class variable @@host of Config, which was created by another Ractor` というメッセージの [Ractor::IsolationError](../class/Ractor=3a=3aIsolationError.md) が発生し、[Ractor#value](../method/Ractor/i/value.md) はそれを原因とする [Ractor::RemoteError](../class/Ractor=3a=3aRemoteError.md) を発生させます。

また、Ruby 4.1 から、デフォルトの GC は Ractor ごとに動作します。各 Ractor は自分のヒープを自分のスレッドで、他の Ractor を止めずに回収します。
全 Ractor を止めるグローバル GC は、明示的な [GC.start](../method/GC/s/start.md)、共有可能オブジェクトの増加、終了した Ractor のヒープの回収のときだけ行われます。詳しくは [GC](../class/GC.md) を参照してください。

また、Ruby 4.1 から、[Ractor.new](../method/Ractor/s/new.md) のブロックは [Ractor.shareable_proc](../method/Ractor/s/shareable_proc.md) と同じ規則で隔離されます。
再代入されない外側のローカル変数を通して shareable なオブジェクトを参照できます。[feature:22444]

## Class Methods

- [\[\]](../method/Ractor/s/=5b=5d.md)
- [\[\]=](../method/Ractor/s/=5b=5d=3d.md)
- [count](../method/Ractor/s/count.md)
- [current](../method/Ractor/s/current.md)
- [main](../method/Ractor/s/main.md)
- [main?](../method/Ractor/s/main=3f.md)
- [make_shareable](../method/Ractor/s/make_shareable.md)
- [new](../method/Ractor/s/new.md)
- [receive](../method/Ractor/s/receive.md)
- [recv](../method/Ractor/s/recv.md)
- [select](../method/Ractor/s/select.md)
- [shareable?](../method/Ractor/s/shareable=3f.md)
- [shareable_lambda](../method/Ractor/s/shareable_lambda.md)
- [shareable_proc](../method/Ractor/s/shareable_proc.md)
- [store_if_absent](../method/Ractor/s/store_if_absent.md)

## Instance Methods

- [<<](../method/Ractor/i/=3c=3c.md)
- [send](../method/Ractor/i/send.md)
- [\[\]](../method/Ractor/i/=5b=5d.md)
- [\[\]=](../method/Ractor/i/=5b=5d=3d.md)
- [alive?](../method/Ractor/i/alive=3f.md)
- [close](../method/Ractor/i/close.md)
- [default_port](../method/Ractor/i/default_port.md)
- [join](../method/Ractor/i/join.md)
- [monitor](../method/Ractor/i/monitor.md)
- [name](../method/Ractor/i/name.md)
- [unmonitor](../method/Ractor/i/unmonitor.md)
- [value](../method/Ractor/i/value.md)
