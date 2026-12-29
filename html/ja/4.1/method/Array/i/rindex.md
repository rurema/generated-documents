# Array#rindex

### def rindex(val, offset: -1)           -> Integer | nil
### def rindex(offset: -1) {|item| ... }  -> Integer | nil
### def rindex(offset: -1)                -> Enumerator

指定された val と == で等しい最後の要素の位置を返します。
等しい要素がひとつもなかった時には nil を返します。

ブロックが与えられた時には、各要素を右(末尾)から順に引数としてブロックを実行し、ブロックが真を返す最初の要素の位置を返します。
ブロックが真を返す要素がなかった時には nil を返します。

引数、ブロックのどちらも与えられなかった時には、自身と rindex から生成した
[Enumerator](../../../class/Enumerator.md) オブジェクトを返します。

- **param** `val` -- オブジェクトを指定します。
- **param** `offset` -- 探索を始める位置を整数で指定します。負の値は末尾からの位置です。
- **raise** `TypeError` -- `offset` に nil など整数以外の(暗黙の型変換が行えない)オブジェクトを指定した場合に発生します。

```ruby title="例"
p [1, 0, 0, 1, 0].rindex(1)   # => 3
p [1, 0, 0, 0, 0].rindex(1)   # => 0
p [0, 0, 0, 0, 0].rindex(1)   # => nil
p [0, 1, 0, 1, 0].rindex {|v| v > 0}   # => 3
```

`offset` を指定した場合は、その位置の要素から先頭に向かって探索します。
`offset` が負の場合は末尾からの位置として扱い、
末尾より後ろの場合は末尾の要素から探索します。
先頭より前の場合は nil を返します。

```ruby title="例"
a = [1, 2, 3, 2, 1]
p a.rindex(2, offset: 2)                # => 1
p a.rindex(2, offset: -1)               # => 3
p a.rindex(offset: 3) {|v| v == 2 }     # => 3
p a.rindex(2, offset: 0)                # => nil
```

- **SEE** [Array#index](../../../method/Array/i/index.md)
