# IO::Buffer#advance

### def advance(amount) -> self

自身がメモリ領域を所有していないバッファの先頭を、`amount` バイト進めます。

進めた分だけ、バッファの大きさが減ります。
メモリ領域の移動や変更は行われません。
対象になるのは [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) と、[IO::Buffer.for](../../../method/IO=3a=3aBuffer/s/for.md) で作った外部バッファです。
`self` を返します。

参照元とロックの状態は変わりません。
バッファの見え方を変えるだけなので、読み取り専用のバッファやロック中のバッファに対しても呼べます。
`amount` が現在の大きさと同じ場合は、大きさ 0 の空のバッファになります。

親のスライスを進めると、そこから作った子のスライスの見える範囲も同じだけずれます。

- **param** `amount` -- 進めるバイト数を指定します。

- **raise** `ArgumentError` -- `amount` が負の場合や、現在の大きさを超える場合に発生します。

- **raise** `IO::Buffer::AccessError` -- 自身がメモリ領域を所有するバッファに対して呼び出した場合に発生します。
  [IO::Buffer.new](../../../method/IO=3a=3aBuffer/s/new.md) で作った内部バッファ、マップバッファ、[IO::Buffer.map](../../../method/IO=3a=3aBuffer/s/map.md) で作ったバッファが該当します。

- **raise** `IO::Buffer::InvalidatedError` -- 無効になったスライスに対して呼び出した場合に発生します。

- **raise** `FrozenError` -- 凍結済みのバッファに対して呼び出した場合に発生します。

```ruby
buf = IO::Buffer.new(8)
buf.set_string("abcdefgh")

part = buf.slice(2, 4)
p part.get_string   # => "cdef"

part.advance(1)
p part.size         # => 3
p part.get_string   # => "def"
p buf.get_string    # => "abcdefgh"

p IO::Buffer.for("test").advance(1).get_string # => "est"

buf.advance(1) # ~> IO::Buffer::AccessError
```

```ruby title="例: 親のスライスを進める"
buf = IO::Buffer.for("abcdef")
parent = buf.slice(1, 4)
child = parent.slice(1, 2)
p child.get_string  # => "cd"

parent.advance(1)
p child.get_string  # => "de"
```

- **SEE** [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md), [IO::Buffer#source](../../../method/IO=3a=3aBuffer/i/source.md), [IO::Buffer::Slice#resize](../../../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md)
