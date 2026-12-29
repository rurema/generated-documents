# class IO::Buffer::Slice < IO::Buffer

別の [IO::Buffer](../class/IO=3a=3aBuffer.md) の一部を参照する [IO::Buffer](../class/IO=3a=3aBuffer.md) です。
Ruby 4.1 で導入されました。

[IO::Buffer#slice](../method/IO=3a=3aBuffer/i/slice.md) か [IO::Buffer::Slice.new](../method/IO=3a=3aBuffer=3a=3aSlice/s/new.md) で作ります。
バイトのコピーはせず、参照元(`source`)への参照を保持します。
参照元は [IO::Buffer#source](../method/IO=3a=3aBuffer/i/source.md) で取得できます。
スライスからさらにスライスを作った場合の参照元は、平坦化されずに直接の親になります。

スライスは、参照範囲が参照元の範囲に収まっている間だけ有効です。
参照元が [IO::Buffer::Storage#free](../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md) や [IO::Buffer::Storage#transfer](../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) で手放されたときや、縮小されて参照範囲が外に出たときは、無効になります。
無効なスライスの内容を読み出そうとすると [IO::Buffer::InvalidatedError](../class/IO=3a=3aBuffer=3a=3aInvalidatedError.md) が発生します。
無効かどうかは [IO::Buffer#valid?](../method/IO=3a=3aBuffer/i/valid=3f.md) で調べられます。

参照範囲が再び参照元の範囲内に収まれば、有効に戻ります。
参照元のメモリ領域が別のアドレスに再確保されても、無効にはなりません。
無効なスライスでも、[IO::Buffer#source](../method/IO=3a=3aBuffer/i/source.md) は参照元を返します。

書き込みは参照元のメモリに反映されます。
読み取り専用かどうかなどの権限は、参照元に従います。
読み取り専用のバッファのスライスに書き込もうとすると、[IO::Buffer::AccessError](../class/IO=3a=3aBuffer=3a=3aAccessError.md) が発生します。

参照元がロックされている間は、スライスの [IO::Buffer#locked?](../method/IO=3a=3aBuffer/i/locked=3f.md) も true になります。
スライスを [IO::Buffer#locked](../method/IO=3a=3aBuffer/i/locked.md) でロックすると、メモリ領域全体がロックされ、参照元の [IO::Buffer::Storage#resize](../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md) は [IO::Buffer::LockedError](../class/IO=3a=3aBuffer=3a=3aLockedError.md) になります。
ロック中でも、スライスの [IO::Buffer::Slice#resize](../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md) と [IO::Buffer#advance](../method/IO=3a=3aBuffer/i/advance.md) は呼べます。

[IO::Buffer::Slice#resize](../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md) と [IO::Buffer#advance](../method/IO=3a=3aBuffer/i/advance.md) は、見える範囲を変えるだけです。
メモリ領域の確保・解放・コピーは行いません。

メモリ領域の確保と解放に関するメソッドは、このクラスにはありません。
[IO::Buffer::Storage#free](../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md)・[IO::Buffer::Storage#transfer](../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) と、[IO::Buffer::Storage#mapped?](../method/IO=3a=3aBuffer=3a=3aStorage/i/mapped=3f.md)・[IO::Buffer::Storage#external?](../method/IO=3a=3aBuffer=3a=3aStorage/i/external=3f.md)・[IO::Buffer::Storage#internal?](../method/IO=3a=3aBuffer=3a=3aStorage/i/internal=3f.md)・[IO::Buffer::Storage#shared?](../method/IO=3a=3aBuffer=3a=3aStorage/i/shared=3f.md)・[IO::Buffer::Storage#private?](../method/IO=3a=3aBuffer=3a=3aStorage/i/private=3f.md) を呼ぶと、[NoMethodError](../class/NoMethodError.md) が発生します。
また [IO::Buffer.for](../method/IO=3a=3aBuffer/s/for.md)・[IO::Buffer.map](../method/IO=3a=3aBuffer/s/map.md)・[IO::Buffer.string](../method/IO=3a=3aBuffer/s/string.md) も、このクラスでは未定義です。

[IO::Buffer::Slice#dup](../method/IO=3a=3aBuffer=3a=3aSlice/i/dup.md) と [IO::Buffer::Slice#clone](../method/IO=3a=3aBuffer=3a=3aSlice/i/clone.md) は、ビューをコピーします。
バイトはコピーされません。
複製は元と同じ参照元・位置・大きさを持ち、どちらから書き込んでも同じメモリに書かれます。

```ruby
buf = IO::Buffer.for("abcdef")
parent = buf.slice(1, 4)
child = parent.slice(1, 2)

p child.source.equal?(parent) # => true
p parent.source.equal?(buf)   # => true
p child.get_string            # => "cd"

# 親のスライスを進めると、子のスライスの見える範囲もずれる
parent.advance(1)
p child.get_string            # => "de"
```

- **SEE** [IO::Buffer](../class/IO=3a=3aBuffer.md), [IO::Buffer::Storage](../class/IO=3a=3aBuffer=3a=3aStorage.md), [IO::Buffer#slice](../method/IO=3a=3aBuffer/i/slice.md)

## Class Methods

- [new](../method/IO=3a=3aBuffer=3a=3aSlice/s/new.md)

## Instance Methods

- [clone](../method/IO=3a=3aBuffer=3a=3aSlice/i/clone.md)
- [dup](../method/IO=3a=3aBuffer=3a=3aSlice/i/dup.md)
- [resize](../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md)
