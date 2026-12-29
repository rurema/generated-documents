# String#bit_index

### def bit_index(bit, offset = 0, lsb_first: true) -> Integer | nil
### def bit_index(bit, offset, length, lsb_first: true) -> Integer | nil
### def bit_index(bit, range, lsb_first: true) -> Integer | nil

`self` の中で最初に値が `bit` に等しいビットの位置を、0 から数えた整数で返します。

そのようなビットが無い場合は `nil` を返します。

`offset` を指定すると、ビット位置 `offset` から探し始めます。返される位置は、その場合も `self` の先頭から数えた値です。`offset` が `self` の末尾以降の場合は `nil` を返します。

`offset` と `length` を指定すると、`offset` から `length` ビット分を探す範囲にします。`range` を指定すると、`range` が示すビットの範囲を探す範囲にします。探す範囲の終わりが `self` の末尾を超える場合は、末尾までを探します。

既定では、各バイト内のビットは最下位ビット(LSB)から最上位ビット(MSB)の順に番号が付きます。`lsb_first` に `false` を指定すると、バイトの並び順はそのままに、各バイト内のビット番号だけが最上位ビット(MSB)から最下位ビット(LSB)の順になります。

探索は `self` のバイト列に対して行われ、文字エンコーディングには依存しません。

- **param** `bit` -- 探すビットの値を `0` か `1` で指定します。
- **param** `offset` -- 探し始めるビットの位置を 0 から数えた整数で指定します。省略した場合は 0 です。
- **param** `length` -- 探す範囲の長さをビット数で指定します。
- **param** `range` -- 探す範囲を [Range](../../../class/Range.md) オブジェクトで指定します。
- **param** `lsb_first` -- バイト内のビットの番号の付け方を指定します。既定は `true`(最下位ビットが 0 番目)です。`false` を指定すると最上位ビットが 0 番目になります。
- **return** -- 見つかったビットの位置を、`self` の先頭から数えた整数で返します。見つからない場合は `nil` を返します。
- **raise** `IndexError` -- `offset` または `range` の端点に負の値を指定した場合に発生します。
- **raise** `ArgumentError` -- `length` に負の数を指定した場合に発生します。
- **raise** `ArgumentError` -- `range` と `length` を同時に指定した場合に発生します。
- **raise** `ArgumentError` -- `bit` に `0`、`1` 以外の整数を指定した場合に発生します。
- **raise** `ArgumentError` -- ビット位置として表現できないほど大きい値を指定した場合に発生します。
- **raise** `ArgumentError` -- `lsb_first` に `true`、`false` 以外を指定した場合に発生します。
- **raise** `TypeError` -- `bit` に整数以外を指定した場合に発生します。

```ruby title="例"
data = "\xF0".b
p data.bit_index(1)     # => 4
p data.bit_index(0)     # => 0
p "\x00".b.bit_index(1) # => nil

p data.bit_index(1, 5)  # => 5
p data.bit_index(0, 4)  # => nil
p data.bit_index(1, 8)  # => nil

p data.bit_index(1, 0, 4)   # => nil
p data.bit_index(1, 4..)    # => 4
p data.bit_index(1, 7, 100) # => 7

p data.bit_index(1, lsb_first: false) # => 0
p data.bit_index(0, lsb_first: false) # => 4
```

- **SEE** [String#bit_get](../../../method/String/i/bit_get.md), [String#bit_count](../../../method/String/i/bit_count.md), [String#bit_set?](../../../method/String/i/bit_set=3f.md)
