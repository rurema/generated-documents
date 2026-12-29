# Ractor.new

### def Ractor.new(*args, name: nil) {|*args| ... } -> Ractor

Ractor を生成して、ブロックの評価を開始します。
生成した Ractor を返します。

ブロックは外側のスコープから隔離されます。ブロックの中の `self` は生成した Ractor です。
隔離の規則は [Ractor.shareable_proc](../../../method/Ractor/s/shareable_proc.md) と同じです。
ブロックは、外側のローカル変数のうち、再代入されず、かつ shareable なオブジェクトを参照しているものだけを読めます。
再代入されるローカル変数は、再代入がブロックより後にあっても参照できません。
外側のローカル変数への代入、shareable でないオブジェクトを参照している外側のローカル変数の参照、`yield` があると [Ractor::IsolationError](../../../class/Ractor=3a=3aIsolationError.md) が発生します。
隔離はブロックの複製に対して行われるので、`&` で渡した [Proc](../../../class/Proc.md) 自体は変更されません。

`&` で [Method#to_proc](../../../method/Method/i/to_proc.md) が作った [Proc](../../../class/Proc.md) を渡した場合（`&1.method(:to_s)` など）は、そのメソッドのレシーバが shareable でなければなりません。
レシーバが shareable でないと [Ractor::IsolationError](../../../class/Ractor=3a=3aIsolationError.md) が発生します。
トップレベルで定義したメソッドを `&method(:foo)` のように渡すと、レシーバの `main` オブジェクトは shareable でないためこの例外になります。[bug:22507]

また、Ruby 4.1 から、生成した Ractor は、生成元のスレッドの fiber storage（[Fiber.\[\]](../../../method/Fiber/s/=5b=5d.md)）と [Thread.handle_interrupt](../../../method/Thread/s/handle_interrupt.md) の設定を引き継ぎません。

- **param** `args` -- ブロックの引数として渡されます。
            値が shareable である場合はそのインスタンスが、そうでない場合はコピーが試みられた値が渡されます。
            コピーできない値であった場合は例外が発生します。
- **param** `name` -- Ractor の名前を指定します。
- **raise** `Ractor::IsolationError` -- ブロックが外側のローカル変数に代入している場合、再代入される外側のローカル変数や shareable でないオブジェクトを参照している外側のローカル変数を参照している場合、`yield` を使っている場合に発生します。
- **raise** `Ractor::IsolationError` -- `&` で [Method#to_proc](../../../method/Method/i/to_proc.md) が作った [Proc](../../../class/Proc.md) を渡し、そのメソッドのレシーバが shareable でない場合に発生します。

```ruby title="例: 外側のローカル変数の参照"
a = 1
p Ractor.new { a }.value # => 1

b = []
Ractor.new { b } # ~> Ractor::IsolationError

c = 1
Ractor.new { c } # ~> Ractor::IsolationError
c = 2
```

```ruby title="例: 外側のオブジェクトを引数で渡す"
a = [1, 2]
r = Ractor.new(a) {|x| x.sum }
p r.value # => 3
```


```ruby title="例: Method#to_proc が作った Proc を渡す"
p Ractor.new(&1.method(:to_s)).value # => "1"

def foo = 1
Ractor.new(&method(:foo)) # ~> Ractor::IsolationError
```

```ruby title="例: fiber storage は引き継がない"
Fiber[:key] = 1
p Ractor.new { Fiber[:key] }.value # => nil
```
