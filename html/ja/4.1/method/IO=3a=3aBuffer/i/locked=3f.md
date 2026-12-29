# IO::Buffer#locked?

### def locked? -> bool

バッファがロックされている場合に true を返します。

ロックされた [IO::Buffer::Storage](../../../class/IO=3a=3aBuffer=3a=3aStorage.md) は、大きさの変更や解放、所有権の移動ができません。
[IO::Buffer#locked](../../../method/IO=3a=3aBuffer/i/locked.md) は入れ子にして呼べます。

ロックは、同じメモリ領域を参照する [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) と共有されます。
参照元がロックされている間は、スライスの `locked?` も true になります。
スライスをロックすると、メモリ領域全体がロックされます。
システムコールでバッファを使っている間に、そのバッファが移動しないことを保証するための仕組みです。

- **SEE** [IO::Buffer#locked](../../../method/IO=3a=3aBuffer/i/locked.md)
