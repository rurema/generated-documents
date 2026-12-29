# IO::Buffer#valid?

### def valid? -> bool

バッファがアクセス可能な場合に true を返します。

別のバッファの一部を参照している([IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md) で作った)[IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) は、参照元が [IO::Buffer::Storage#free](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md) や [IO::Buffer::Storage#transfer](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) で手放されたときや、縮小されて参照範囲が外に出たときに、アクセスできなくなります。
参照範囲が再び参照元の範囲内に収まれば、有効に戻ります。
参照元のメモリ領域が別のアドレスに再確保されても、無効にはなりません。

```ruby
buf = IO::Buffer.new(8)
part = buf.slice(4, 4)
p part.valid? # => true

buf.resize(4)
p part.valid? # => false

buf.resize(8)
p part.valid? # => true
```
