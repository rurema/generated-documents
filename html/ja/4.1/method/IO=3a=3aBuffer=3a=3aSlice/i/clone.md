# IO::Buffer::Slice#clone

### def dup -> IO::Buffer::Slice
### def clone -> IO::Buffer::Slice

スライスのビューをコピーして返します。

バイトはコピーしません。
複製は元と同じ参照元・位置・大きさを持ちます。
複製に対する [IO::Buffer#advance](../../../method/IO=3a=3aBuffer/i/advance.md) や [IO::Buffer::Slice#resize](../../../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md) は、元のスライスのビューに影響しません。
どちらから書き込んでも、同じメモリに書かれます。

凍結済みのスライスに対しては、`dup` の結果は凍結されず、`clone` の結果は凍結されます。

```ruby
buf = IO::Buffer.for("abcdef").dup
slice = buf.slice(1, 3)

# 複製の advance は、元のスライスのビューに影響しない
copy = slice.dup
copy.advance(1)
p copy.get_string   # => "cd"
p slice.get_string  # => "bcd"

# どちらから書き込んでも、同じメモリに書かれる
other = slice.dup
other.set_string("XY")
p buf.get_string    # => "aXYdef"
```

- **SEE** [IO::Buffer::Storage#dup](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/dup.md)
