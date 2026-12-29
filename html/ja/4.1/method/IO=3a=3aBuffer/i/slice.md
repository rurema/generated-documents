# IO::Buffer#slice

### def slice(offset = 0, length = nil) -> IO::Buffer::Slice

バッファの一部を指す新しい [IO::Buffer](../../../class/IO=3a=3aBuffer.md) を返します。

メモリのコピーは行わず、返されるバッファは元のバッファと同じメモリ領域を参照します。
そのため、一方への書き込みはもう一方からも見えます。
元のバッファが文字列やファイルに由来する場合、その関連も引き継がれます。

Ruby 4.1 からは [IO::Buffer::Slice](../../../class/IO=3a=3aBuffer=3a=3aSlice.md) のインスタンスを返します。
返されたスライスは `self` を参照元として保持し、[IO::Buffer#source](../../../method/IO=3a=3aBuffer/i/source.md) で取得できます。
スライスからさらにスライスを作った場合の参照元は、直接の親です。

参照元が [IO::Buffer::Storage#free](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md) や [IO::Buffer::Storage#transfer](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) で手放されたときや、縮小されて参照範囲が外に出たときは、スライスは無効になります。
参照範囲が再び参照元の範囲内に収まれば、有効に戻ります。
参照元のメモリ領域が別のアドレスに再確保されても、無効にはなりません。

- **param** `offset` -- 参照を開始する位置をバッファの先頭からのバイト数で指定します。
           省略した場合は 0 になります。
- **param** `length` -- 参照するバイト数を指定します。
           省略した場合はバッファの末尾までになります。
- **raise** `ArgumentError` -- offset や length が負の場合、
             または offset と length の合計がバッファのバイト数を超える場合に発生します。

```ruby
buf = IO::Buffer.new(8)
buf.set_string("Ruby")

part = buf.slice(0, 4)
p part.get_string # => "Ruby"

# 同じメモリ領域を参照しているので、変更は元のバッファにも反映される
part.set_string("Xy")
p buf.get_string  # => "Xyby\x00\x00\x00\x00"
```

- **SEE** [IO::Buffer#copy](../../../method/IO=3a=3aBuffer/i/copy.md), [IO::Buffer::Slice.new](../../../method/IO=3a=3aBuffer=3a=3aSlice/s/new.md), [IO::Buffer#source](../../../method/IO=3a=3aBuffer/i/source.md), [IO::Buffer#advance](../../../method/IO=3a=3aBuffer/i/advance.md)
