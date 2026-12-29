# String#bit_put

### def bit_put(offset, value, lsb_first: true) -> self
### def bit_put(offset, length, value, lsb_first: true) -> self
### def bit_put(range, value, lsb_first: true) -> self

0 から数えたビット位置 `offset` のビットに `value` を書き込んで `self` を返します。

`offset` と `value` だけを指定する形では、`value` は `0` か `1` で、1 ビットだけを書き込みます。`length` を指定すると、`offset` から `length` ビット分に非負の整数 `value` を書き込みます。`range` を指定すると、`range` が示すビットの範囲に `value` を書き込みます。`value` の最下位ビットが範囲の最初のビットになります。[String#bit_get](../../../method/String/i/bit_get.md) で同じ範囲を読むと、書き込んだ値が得られます。

範囲の外側のビットは変化しません。範囲の端点に負の値を指定しても `self` の末尾から数えることはありません。末尾まで書き込むには終端のない範囲を使います。

`value` は範囲のビット数に収まっていなければなりません。収まらない値や負の値を指定した場合は、切り詰められるのではなく `RangeError` が発生し、`self` は変化しません。下位のビットだけを書き込みたい場合は、あらかじめ `value` をマスクします。

指定した範囲は全体が `self` の範囲内に収まっていなければなりません。範囲が `self` の末尾を超える場合は、切り詰められるのではなく `IndexError` が発生し、`self` が伸びることはありません。ビット数が 0 の範囲には `0` だけを指定でき、何も書き込みません。ただし、その開始位置が `self` の末尾を超えている場合は `IndexError` が発生します。

既定では、各バイト内のビットは最下位ビット(LSB)から最上位ビット(MSB)の順に番号が付きます。`lsb_first` に `false` を指定すると、バイトの並び順はそのままに、各バイト内のビット番号だけが最上位ビット(MSB)から最下位ビット(LSB)の順になります。範囲に書き込む場合は、範囲の最初のビットに、`value` を範囲のビット数で表したときの最上位ビットが書き込まれます。

書き込みは `self` のバイト列に対して行われ、文字エンコーディングは変化しません。

- **param** `offset` -- 書き込みを開始するビットの位置を 0 から数えた整数で指定します。
- **param** `length` -- 書き込むビット数を指定します。
- **param** `range` -- 書き込むビットの範囲を [Range](../../../class/Range.md) オブジェクトで指定します。
- **param** `value` -- 書き込む値を非負の整数で指定します。範囲のビット数に収まっていなければなりません。
- **param** `lsb_first` -- バイト内のビットの番号の付け方を指定します。既定は `true`(最下位ビットが 0 番目)です。`false` を指定すると最上位ビットが 0 番目になります。
- **return** -- `self` を返します。
- **raise** `RangeError` -- `value` が負の場合、または範囲のビット数に収まらない場合に発生します。
- **raise** `IndexError` -- `offset` または `range` の端点に負の値を指定した場合、または範囲の一部が `self` の外に及ぶ場合に発生します。
- **raise** `ArgumentError` -- `length` に負の数を指定した場合に発生します。
- **raise** `ArgumentError` -- `range` と `length` を同時に指定した場合に発生します。
- **raise** `ArgumentError` -- ビット位置として表現できないほど大きい値を指定した場合に発生します。
- **raise** `ArgumentError` -- `lsb_first` に `true`、`false` 以外を指定した場合に発生します。
- **raise** `FrozenError` -- `self` が凍結されている場合に発生します。書き込むビット数が 0 の場合でも発生します。

```ruby title="例"
s = "\x00".b
p s.bit_put(1, 1) # => "\x02"
p s               # => "\x02"

s = "\x00\x00".b
p s.bit_put(4, 8, 0xAF) # => "\xF0\n"
p s.bit_get(4, 8)       # => 175

s = "\x00\x00".b
p s.bit_put(8.., 0xAA) # => "\x00\xAA"

s = "\xFF\xFF".b
p s.bit_put(4, 8, 0) # => "\x0F\xF0"

s = "\x00".b
p s.bit_put(0, 4, 0x1F & 0xF) # => "\x0F"
s.bit_put(0, 4, 0x1F)         # ~> RangeError: 31 out of 4-bit range

p "\x00".b.bit_put(1, 1, lsb_first: false) # => "@"
```

- **SEE** [String#bit_get](../../../method/String/i/bit_get.md), [String#bit_set](../../../method/String/i/bit_set.md), [String#bit_clear](../../../method/String/i/bit_clear.md), [String#bit_flip](../../../method/String/i/bit_flip.md)
