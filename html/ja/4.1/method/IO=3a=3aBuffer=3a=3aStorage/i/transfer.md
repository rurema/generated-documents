# IO::Buffer::Storage#transfer

### def transfer -> IO::Buffer::Storage

メモリ領域の所有権を新しい [IO::Buffer::Storage](../../../class/IO=3a=3aBuffer=3a=3aStorage.md) へ移し、その新しいバッファを返します。

所有権を手放した自身は、どのメモリ領域も指さない状態になります。
この状態は [IO::Buffer#null?](../../../method/IO=3a=3aBuffer/i/null=3f.md) で調べられます。
自身から [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md) で作った [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) は、無効になります。

[IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) には、このメソッドはありません。

- **raise** `FrozenError` -- 凍結済みのバッファに対して呼び出した場合に発生します。
- **raise** `IO::Buffer::LockedError` -- ロックされているバッファに対して呼び出した場合に発生します。

```ruby
buf = IO::Buffer.new(4)
buf.set_string("Ruby")

other = buf.transfer
p other.get_string # => "Ruby"

p buf.null? # => true
p buf.size  # => 0
```

- **SEE** [IO::Buffer::Storage#free](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md), [IO::Buffer#null?](../../../method/IO=3a=3aBuffer/i/null=3f.md)
