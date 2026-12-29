# IO::Buffer#bit_count

### def bit_count(offset = 0, length = nil) -> Integer

バッファに含まれる、立っているビット(値が `1` のビット)の数を返します。

ポピュレーションカウント、あるいはハミング重みとも呼ばれます。

`offset` と `length` を指定すると、バッファの一部の範囲だけを対象に数えます。

- **param** `offset` -- 数える範囲の開始位置をバッファの先頭からのバイト数で指定します。省略した場合は `0` です。
- **param** `length` -- 数える範囲の長さをバイト数で指定します。省略した場合は `offset` からバッファの終端までです。
- **return** -- 対象の範囲に含まれる、立っているビットの数を返します。
- **raise** `ArgumentError` -- `offset` と `length` の合計がバッファのバイト数を超える場合に発生します。

```ruby title="例"
p IO::Buffer.for("\xFF\x00\x0F").bit_count       # => 12
p IO::Buffer.for("\xFF\x00\x0F").bit_count(1, 2) # => 4
```

- **SEE** [IO::Buffer#~](../../../method/IO=3a=3aBuffer/i/=7e.md), [String#bit_count](../../../method/String/i/bit_count.md)
