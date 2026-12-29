# IO::Buffer#locked

### def locked { ... } -> object

ブロックを実行する間、バッファをロックします。ブロックの値を返します。

ロックされている間、そのバッファに対して [IO::Buffer::Storage#resize](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md) や
[IO::Buffer::Storage#free](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md)、[IO::Buffer::Storage#transfer](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) を呼ぶと
[IO::Buffer::LockedError](../../../class/IO=3a=3aBuffer=3a=3aLockedError.md) が発生します。
[IO::Buffer#locked](../../../method/IO=3a=3aBuffer/i/locked.md) は、ロック中のバッファに対しても呼べます。
ロックは同じメモリ領域を参照する [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) と共有されるため、
スライスをロックしている間は、参照元の [IO::Buffer::Storage#resize](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md) も [IO::Buffer::LockedError](../../../class/IO=3a=3aBuffer=3a=3aLockedError.md) になります。
ロック中でも、スライスの [IO::Buffer::Slice#resize](../../../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md) と [IO::Buffer#advance](../../../method/IO=3a=3aBuffer/i/advance.md) は呼べます。
バッファへの読み書き自体はロック中も行えます。

システムコールでバッファを使っている間に、そのバッファが移動したり解放されたりしないことを保証するための仕組みです。
スレッド安全ではないため、複数のスレッドでバッファを共有する場合は別に同期の手段が必要です。

ブロックの実行中に例外が発生した場合もロックは解除されます。

- **raise** `LocalJumpError` -- ブロックを渡さなかった場合に発生します。


```ruby
buf = IO::Buffer.new(4)

p buf.locked?                # => false
p buf.locked { buf.locked? } # => true
p buf.locked?                # => false

# ブロックの値がそのまま返る
p buf.locked { "done" }      # => "done"
```

```ruby title="例: ロック中は大きさの変更や解放ができない"
buf = IO::Buffer.new(4)
buf.locked { buf.resize(8) } # ~> IO::Buffer::LockedError
```

- **SEE** [IO::Buffer#locked?](../../../method/IO=3a=3aBuffer/i/locked=3f.md)
