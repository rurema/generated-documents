# IO::Buffer::Slice.new

### def IO::Buffer::Slice.new(source, offset = 0, length = nil) -> IO::Buffer::Slice

`source` の一部を参照するスライスを作って返します。

バイトのコピーはせず、`source` への参照を保持します。
`offset` と `length` を省略すると、`source` 全体を参照します。
`length` だけを省略すると、`offset` から末尾までを参照します。

- **param** `source` -- 参照元を [IO::Buffer](../../../class/IO=3a=3aBuffer.md) で指定します。[IO::Buffer::Storage](../../../class/IO=3a=3aBuffer=3a=3aStorage.md) でも [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) でも指定できます。
- **param** `offset` -- 参照を開始する位置を、`source` の先頭からのバイト数で指定します。
- **param** `length` -- 参照するバイト数を指定します。省略すると、`offset` から末尾までになります。
- **raise** `ArgumentError` -- 引数を渡さなかった場合、`offset` や `length` が負の場合、`offset` が `source` の大きさを超える場合、または `offset` と `length` の合計が `source` の大きさを超える場合に発生します。
- **raise** `TypeError` -- `source` が [IO::Buffer](../../../class/IO=3a=3aBuffer.md) でない場合に発生します。

```ruby
buf = IO::Buffer.for("abcdefgh")

p IO::Buffer::Slice.new(buf, 2, 4).get_string # => "cdef"
p IO::Buffer::Slice.new(buf, 2).get_string    # => "cdefgh"
p IO::Buffer::Slice.new(buf).get_string       # => "abcdefgh"

# offset が source の大きさと同じ場合は、大きさ 0 のスライスになる
p IO::Buffer::Slice.new(buf, 8).size          # => 0

IO::Buffer::Slice.new(buf, 9)    # ~> ArgumentError
IO::Buffer::Slice.new(buf, 6, 4) # ~> ArgumentError
IO::Buffer::Slice.new("abc")     # ~> TypeError
```

- **SEE** [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md)
