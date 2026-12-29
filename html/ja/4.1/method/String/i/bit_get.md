# String#bit_get

### def bit_get(offset, lsb_first: true) -> Integer | nil
### def bit_get(offset, length, lsb_first: true) -> Integer | nil
### def bit_get(range, lsb_first: true) -> Integer | nil

0 から数えたビット位置 `offset` のビットを `0` か `1` の整数で返します。

`offset` が `self` の範囲を超える場合は `nil` を返します。

`length` を指定すると、`offset` から `length` ビット分を 1 つの非負の整数として返します。`range` を指定すると、`range` が示すビットの範囲を 1 つの非負の整数として返します。範囲の最初のビットが結果の最下位ビットになり、範囲の幅に上限はありません(64 ビットを超える場合は大きな整数を返します)。範囲の端点に負の値を指定しても `self` の末尾から数えることはありません。末尾まで読むには終端のない範囲を使います。

範囲の一部が `self` の末尾を超える場合は、切り詰められるのではなく `nil` を返します。ビット数が 0 の範囲は `0` を返しますが、その開始位置が `self` の末尾を超えている場合は `nil` を返します。

既定では、各バイト内のビットは最下位ビット(LSB)から最上位ビット(MSB)の順に番号が付きます。`lsb_first` に `false` を指定すると、バイトの並び順はそのままに、各バイト内のビット番号だけが最上位ビット(MSB)から最下位ビット(LSB)の順になります。範囲を読む場合は、範囲の最初のビットが結果の最上位ビットになります。

- **param** `offset` -- 取得するビットの位置を 0 から数えた整数で指定します。
- **param** `length` -- 取得するビット数を指定します。
- **param** `range` -- 取得するビットの範囲を [Range](../../../class/Range.md) オブジェクトで指定します。
- **param** `lsb_first` -- バイト内のビットの番号の付け方を指定します。既定は `true`(最下位ビットが 0 番目)です。`false` を指定すると最上位ビットが 0 番目になります。
- **return** -- `length` と `range` を指定しない場合は、`offset` のビットが立っていれば `1`、立っていなければ `0` を返します。指定した場合は、その範囲のビットを整数として返します。どちらの場合も、対象が `self` の範囲を超える場合は `nil` を返します。
- **raise** `IndexError` -- `offset` または `range` の端点に負の値を指定した場合に発生します。
- **raise** `ArgumentError` -- `length` に負の数を指定した場合に発生します。
- **raise** `ArgumentError` -- `range` と `length` を同時に指定した場合に発生します。
- **raise** `ArgumentError` -- ビット位置として表現できないほど大きい値を指定した場合に発生します。
- **raise** `ArgumentError` -- `lsb_first` に `true`、`false` 以外を指定した場合に発生します。

```ruby title="例"
s = "\xAA".b # 0b10101010
p s.bit_get(0) # => 0
p s.bit_get(1) # => 1
p s.bit_get(8) # => nil
p s.bit_get(0, lsb_first: false) # => 1
p s.bit_get(1, lsb_first: false) # => 0

data = "\xF0\xAA".b
p data.bit_get(0, 8)  # => 240
p data.bit_get(4, 8)  # => 175
p data.bit_get(0..7)  # => 240
p data.bit_get(8..)   # => 170
p data.bit_get(0, 16) # => 43760
p data.bit_get(8, 9)  # => nil
p data.bit_get(8, 0)  # => 0
p data.bit_get(4, 8, lsb_first: false) # => 10

hdr = "\x12\x34\x81\x80".b
p hdr.bit_get(16, 16, lsb_first: false) # => 33152
```

- **SEE** [String#bit_put](../../../method/String/i/bit_put.md), [String#bit_set?](../../../method/String/i/bit_set=3f.md), [String#bit_index](../../../method/String/i/bit_index.md), [String#getbyte](../../../method/String/i/getbyte.md)
