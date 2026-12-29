# Array#find_index

### def find_index(val, offset: 0)          -> Integer | nil
### def index(val, offset: 0)               -> Integer | nil
### def find_index(offset: 0) {|item| ...}  -> Integer | nil
### def index(offset: 0) {|item| ...}       -> Integer | nil
### def find_index(offset: 0)               -> Enumerator
### def index(offset: 0)                    -> Enumerator

条件に一致する最初の要素の位置を返します。

- **param** `val` -- 位置を知りたいオブジェクトを指定します。
- **param** `offset` -- 探索を始める位置を整数で指定します。負の値は末尾からの位置です。
- **raise** `TypeError` -- `offset` に nil など整数以外の(暗黙の型変換が行えない)オブジェクトを指定した場合に発生します。

指定された val と == で等しい最初の要素の位置を返します。
等しい要素がひとつもなかった場合は nil を返します。

```ruby title="例"
p [1, 0, 0, 1, 0].index(1)   # => 0
p [1, 0, 0, 0, 0].index(1)   # => 0
p [0, 0, 0, 0, 0].index(1)   # => nil
```

ブロックが与えられた場合には、各要素を引数として順にブロックを実行し、ブロックが真を返した最初の要素の位置を返します。
一つも真にならなかった場合は nil を返します。

```ruby title="例"
p [0, 1, 0, 1, 0].index {|v| v > 0}   # => 1
```

引数、ブロックのどちらも与えられなかった場合は、
[Enumerator](../../../class/Enumerator.md) のインスタンスを返します。

`offset` を指定した場合は、その位置の要素から末尾に向かって探索します。
`offset` が負の場合は末尾からの位置として扱い、
範囲外の場合は nil を返します。

```ruby title="例"
a = [1, 2, 3, 2, 1]
p a.index(2, offset: 2)                 # => 3
p a.index(1, offset: -1)                # => 4
p a.index(offset: 2) {|v| v == 2 }      # => 3
p a.index(2, offset: 4)                 # => nil
```

- **SEE** [Array#rindex](../../../method/Array/i/rindex.md)
