# IO::Buffer#source

### def source -> IO::Buffer | String | nil

バッファの参照元を返します。

返す値はバッファの作り方によって異なります。

  - [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md) で作ったスライス -- [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md) を呼んだバッファ。スライスからさらに作った場合は、直接の親
  - [IO::Buffer.for](../../../method/IO=3a=3aBuffer/s/for.md) にブロックを渡して作ったバッファ -- 渡した文字列そのもの
  - [IO::Buffer.for](../../../method/IO=3a=3aBuffer/s/for.md) にブロックを渡さずに作ったバッファ -- 内部で作った凍結済みの複製。渡した文字列が凍結済みの場合は、その文字列そのもの
  - [IO::Buffer.new](../../../method/IO=3a=3aBuffer/s/new.md) や [IO::Buffer.map](../../../method/IO=3a=3aBuffer/s/map.md) で作ったバッファ -- nil

無効になったスライスでも、参照元を返します。
[IO::Buffer::Storage#free](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md) や [IO::Buffer::Storage#transfer](../../../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) を呼んだあとのバッファと、[IO::Buffer.for](../../../method/IO=3a=3aBuffer/s/for.md) のブロックを抜けたあとのバッファでは nil を返します。

```ruby
buf = IO::Buffer.new(8)
p buf.source                    # => nil

part = buf.slice(2, 4)
p part.source.equal?(buf)       # => true

# スライスからさらに作った場合は、直接の親が参照元になる
child = part.slice(1, 2)
p child.source.equal?(part)     # => true
p part.source.equal?(buf)       # => true
```

```ruby title="例: IO::Buffer.for で作ったバッファ"
str = +"abc"
p IO::Buffer.for(str) {|b| b.source.equal?(str) } # => true

copy = IO::Buffer.for(str).source
p copy.frozen?        # => true
p copy.equal?(str)    # => false
```

- **SEE** [IO::Buffer#slice](../../../method/IO=3a=3aBuffer/i/slice.md), [IO::Buffer#advance](../../../method/IO=3a=3aBuffer/i/advance.md)
