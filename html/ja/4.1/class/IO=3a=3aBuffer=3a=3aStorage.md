# class IO::Buffer::Storage < IO::Buffer

メモリ領域を管理する [IO::Buffer](../class/IO=3a=3aBuffer.md) です。
Ruby 4.1 で導入されました。

[IO::Buffer.new](../method/IO=3a=3aBuffer/s/new.md)・[IO::Buffer.for](../method/IO=3a=3aBuffer/s/for.md)・[IO::Buffer.map](../method/IO=3a=3aBuffer/s/map.md) が返すのは、このクラスのインスタンスです。
管理するメモリ領域は、Ruby が確保した内部(internal)のもの、仮想メモリ機構でマップされたもの、[String](../class/String.md) など他のオブジェクトから借りた外部(external)のもののいずれかです。

バイト単位の読み書きなどの基本的な操作は、[IO::Buffer](../class/IO=3a=3aBuffer.md) と共通です。
このクラスに固有なのは、メモリ領域の確保と解放に関する次のメソッドです。

  - 大きさと所有権: [IO::Buffer::Storage#resize](../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md)、[IO::Buffer::Storage#transfer](../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md)、[IO::Buffer::Storage#free](../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md)
  - 種類の判定: [IO::Buffer::Storage#internal?](../method/IO=3a=3aBuffer=3a=3aStorage/i/internal=3f.md)、[IO::Buffer::Storage#external?](../method/IO=3a=3aBuffer=3a=3aStorage/i/external=3f.md)、[IO::Buffer::Storage#mapped?](../method/IO=3a=3aBuffer=3a=3aStorage/i/mapped=3f.md)、[IO::Buffer::Storage#shared?](../method/IO=3a=3aBuffer=3a=3aStorage/i/shared=3f.md)、[IO::Buffer::Storage#private?](../method/IO=3a=3aBuffer=3a=3aStorage/i/private=3f.md)

このクラスのインスタンスが、必ずメモリ領域を所有しているわけではありません。
[IO::Buffer.for](../method/IO=3a=3aBuffer/s/for.md) で作った外部バッファも、このクラスのインスタンスです。

[IO::Buffer::Storage#dup](../method/IO=3a=3aBuffer=3a=3aStorage/i/dup.md) と [IO::Buffer::Storage#clone](../method/IO=3a=3aBuffer=3a=3aStorage/i/clone.md) は、バイトをコピーして独立した [IO::Buffer::Storage](../class/IO=3a=3aBuffer=3a=3aStorage.md) を作ります。
別のバッファの一部を参照する [IO::Buffer::Slice](../class/IO=3a=3aBuffer=3a=3aSlice.md) とは、この点が異なります。

```ruby
buf = IO::Buffer.new(8)
p buf.class             # => IO::Buffer::Storage

# dup で作った複製は、元のバッファとは独立している
copy = buf.dup
copy.set_string("Ruby")
p copy.get_string(0, 4) # => "Ruby"
p buf.get_string(0, 4)  # => "\x00\x00\x00\x00"
```

- **SEE** [IO::Buffer](../class/IO=3a=3aBuffer.md), [IO::Buffer::Slice](../class/IO=3a=3aBuffer=3a=3aSlice.md)

## Instance Methods

- [clone](../method/IO=3a=3aBuffer=3a=3aStorage/i/clone.md)
- [dup](../method/IO=3a=3aBuffer=3a=3aStorage/i/dup.md)
- [external?](../method/IO=3a=3aBuffer=3a=3aStorage/i/external=3f.md)
- [free](../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md)
- [internal?](../method/IO=3a=3aBuffer=3a=3aStorage/i/internal=3f.md)
- [mapped?](../method/IO=3a=3aBuffer=3a=3aStorage/i/mapped=3f.md)
- [private?](../method/IO=3a=3aBuffer=3a=3aStorage/i/private=3f.md)
- [resize](../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md)
- [shared?](../method/IO=3a=3aBuffer=3a=3aStorage/i/shared=3f.md)
- [transfer](../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md)
