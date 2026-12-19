# Enumerable#sum

### def sum(init=0)                    -> object
### def sum(init=0) {|e| expr }        -> object

要素の合計を返します。

ブロックが与えられた場合、加算する前に各要素にブロックが適用されます。

selfが空の場合、initを返します。

```ruby title="例"
{ 1 => 10, 2 => 20 }.sum {|k, v| k * v }  # => 50
p (1..10).sum                             # => 55
p (1..10).sum {|v| v * 2 }                # => 110
('a'..'z').sum                            # ~> TypeError
```

init 引数を明示的に指名すると数値以外のオブジェクトにも使えます。

```ruby title="例"
{ 1 => 10, 2 => 20 }.sum([])                   # => [1, 10, 2, 20]
p "a\nb\nc".each_line.lazy.map(&:chomp).sum("")  # => "abc"
p [[1], [[2]], [3]].sum([])        # => [1, [2], 3]
```

`self` が両端とも [Integer](../../../class/Integer.md) の [Range](../../../class/Range.md) で、ブロックが与えられず、`init` が [Float](../../../class/Float.md) でもない場合は、要素を順に足し合わせるのではなく、等差数列の和の公式を使って計算します。そのため、範囲が広くてもすぐに結果が返ります。

```ruby title="例"
p (1..10**20).sum  # => 5000000000000000000050000000000000000000
```

`+` メソッドや `each` メソッドが再定義されている場合、[Enumerable#sum](../../../method/Enumerable/i/sum.md) は再定義を無視することがあります(例えば [Integer#+](../../../method/Integer/i/=2b.md) や [Range#each](../../../method/Range/i/each.md))。

- **SEE** [Array#sum](../../../method/Array/i/sum.md)
