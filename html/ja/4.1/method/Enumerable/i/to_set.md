# Enumerable#to_set

### def to_set -> Set
### def to_set(&block) -> Set

Enumerable オブジェクトの要素から、新しい集合オブジェクトを作ります。

Ruby 4.1 から、引数を受け付けなくなりました。引数を渡すと [ArgumentError](../../../class/ArgumentError.md) が発生します。
ブロックは、集合オブジェクトを生成するための [Set.new](../../../method/Set/s/new.md) に渡されます。
ユーザ定義の集合クラスのインスタンスを作りたいときは、そのクラスの new メソッドを直接呼び出してください。

- **param** `block` -- 集合オブジェクトを生成する [Set.new](../../../method/Set/s/new.md) に渡すブロックを指定します。
- **return** -- 生成された集合オブジェクトを返します。

```ruby
p [30, 10, 20].to_set # => Set[30, 10, 20]
p [30, 10, 20].to_set {|num| num / 10} # => Set[3, 1, 2]
[30, 10, 20].to_set(Set) # ~> ArgumentError
```


- **SEE** [Set.new](../../../method/Set/s/new.md)
