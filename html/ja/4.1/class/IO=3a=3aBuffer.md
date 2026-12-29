# class IO::Buffer < Object

メモリ領域を直接読み書きするための低レベルなバッファを表すクラスです。
Ruby 3.1 で導入されました。

[String](../class/String.md) を経由せずにメモリ領域を扱えるため、コピーを避けた入出力
(zero-copy IO)を実現するために使われます。主に
[Fiber::Scheduler](https://docs.ruby-lang.org/en/4.0/Fiber/Scheduler.html) の実装のような、低レベルな入出力を扱う場面で利用します。

バッファは以下のいずれかの方法で確保されたメモリ領域を指します。

  - 内部(internal) -- Ruby が確保したメモリ領域。[IO::Buffer.new](../method/IO=3a=3aBuffer/s/new.md) で作られます。
  - 外部(external) -- [String](../class/String.md) など、Ruby の他のオブジェクトが持つメモリ領域。
  - マップ(mapped) -- 仮想メモリ機構(Unix の mmap など)で確保されたメモリ領域。

Ruby 4.1 から、このクラスのインスタンスは必ず [IO::Buffer::Storage](../class/IO=3a=3aBuffer=3a=3aStorage.md) か [IO::Buffer::Slice](../class/IO=3a=3aBuffer=3a=3aSlice.md) のどちらかになります。
[IO::Buffer](../class/IO=3a=3aBuffer.md) 自身のインスタンスは作れません。

[IO::Buffer.new](../method/IO=3a=3aBuffer/s/new.md)・[IO::Buffer.for](../method/IO=3a=3aBuffer/s/for.md)・[IO::Buffer.map](../method/IO=3a=3aBuffer/s/map.md) が返すのは [IO::Buffer::Storage](../class/IO=3a=3aBuffer=3a=3aStorage.md) で、メモリ領域を管理します。
[IO::Buffer#slice](../method/IO=3a=3aBuffer/i/slice.md) が返すのは [IO::Buffer::Slice](../class/IO=3a=3aBuffer=3a=3aSlice.md) で、別のバッファの一部を参照します。

メモリ領域の確保と解放に関するメソッド([IO::Buffer::Storage#resize](../method/IO=3a=3aBuffer=3a=3aStorage/i/resize.md)・[IO::Buffer::Storage#free](../method/IO=3a=3aBuffer=3a=3aStorage/i/free.md)・[IO::Buffer::Storage#transfer](../method/IO=3a=3aBuffer=3a=3aStorage/i/transfer.md) と [IO::Buffer::Storage#internal?](../method/IO=3a=3aBuffer=3a=3aStorage/i/internal=3f.md)・[IO::Buffer::Storage#external?](../method/IO=3a=3aBuffer=3a=3aStorage/i/external=3f.md)・[IO::Buffer::Storage#mapped?](../method/IO=3a=3aBuffer=3a=3aStorage/i/mapped=3f.md)・[IO::Buffer::Storage#shared?](../method/IO=3a=3aBuffer=3a=3aStorage/i/shared=3f.md)・[IO::Buffer::Storage#private?](../method/IO=3a=3aBuffer=3a=3aStorage/i/private=3f.md))を持つのは [IO::Buffer::Storage](../class/IO=3a=3aBuffer=3a=3aStorage.md) だけです。
[IO::Buffer::Slice](../class/IO=3a=3aBuffer=3a=3aSlice.md) が持つのは [IO::Buffer::Slice#resize](../method/IO=3a=3aBuffer=3a=3aSlice/i/resize.md) だけです。

```ruby
buf = IO::Buffer.new(8)
p buf.class             # => IO::Buffer::Storage
p buf.slice(2, 4).class # => IO::Buffer::Slice
```

このクラスは実験的な機能です。
将来のバージョンで Ruby と C の双方のインターフェースが変更される可能性があります。

```ruby
buf = IO::Buffer.new(8)
p buf.size          # => 8

buf.set_string("Ruby")
p buf.get_string    # => "Ruby\x00\x00\x00\x00"
p buf.get_string(0, 4)  # => "Ruby"
```

### メモリビュー

Ruby 4.1 から、 [IO::Buffer](../class/IO=3a=3aBuffer.md) は [spec/memory_view](../doc/spec=2fmemory_view.md) をエクスポートします。

1 次元のバイト列としてエクスポートされます。[IO::Buffer#null?](../method/IO=3a=3aBuffer/i/null=3f.md) が真であるバッファや無効になったスライスはエクスポートに失敗します。

エクスポート中はロックされ、 [IO::Buffer#locked?](../method/IO=3a=3aBuffer/i/locked=3f.md) が真になります。詳細は [IO::Buffer#locked](../method/IO=3a=3aBuffer/i/locked.md) を参照してください。

`rb_memory_view_t` 構造体の一部のメンバの値は、 [rb_memory_view_get](../function/rb_memory_view_get.md) に渡されるフラグによって異なります。

- **`RUBY_MEMORY_VIEW_WRITABLE`** が指定された場合、 [IO::Buffer#readonly?](../method/IO=3a=3aBuffer/i/readonly=3f.md) が偽であれば `readonly` が `false` になり、そうでなければエクスポートに失敗します。指定されない場合は `readonly` が `true` になります。
- **`RUBY_MEMORY_VIEW_FORMAT`** が指定されると `format` が `"C"` になり、それ以外の場合は `NULL` になります。どちらもバイト列を意味します。
- **`RUBY_MEMORY_VIEW_MULTI_DIMENSIONAL`** が指定されると `{ n }` ( `n` はメモリビューの要素数 = バイト数)という長さ 1 の `shape` が設定され、それ以外の場合は `NULL` になります。どちらも 1 次元配列を意味します。
- **`RUBY_MEMORY_VIEW_STRIDES`** が指定されると `{ 1 }` という `strides` が設定され、それ以外の場合は `NULL` になります。どちらも contiguous な(連続配置の)配列を意味します。また、このフラグは `RUBY_MEMORY_VIEW_MULTI_DIMENSIONAL` も含み、指定されると `shape` も設定されます。

## Class Methods

- [for](../method/IO=3a=3aBuffer/s/for.md)
- [map](../method/IO=3a=3aBuffer/s/map.md)
- [new](../method/IO=3a=3aBuffer/s/new.md)
- [size_of](../method/IO=3a=3aBuffer/s/size_of.md)
- [string](../method/IO=3a=3aBuffer/s/string.md)

## Instance Methods

- [&](../method/IO=3a=3aBuffer/i/=26.md)
- [^](../method/IO=3a=3aBuffer/i/=5e.md)
- [|](../method/IO=3a=3aBuffer/i/=7c.md)
- [<=>](../method/IO=3a=3aBuffer/i/=3c=3d=3e.md)
- [==](../method/IO=3a=3aBuffer/i/=3d=3d.md)
- [~](../method/IO=3a=3aBuffer/i/=7e.md)
- [advance](../method/IO=3a=3aBuffer/i/advance.md)
- [and!](../method/IO=3a=3aBuffer/i/and=21.md)
- [or!](../method/IO=3a=3aBuffer/i/or=21.md)
- [xor!](../method/IO=3a=3aBuffer/i/xor=21.md)
- [bit_count](../method/IO=3a=3aBuffer/i/bit_count.md)
- [clear](../method/IO=3a=3aBuffer/i/clear.md)
- [copy](../method/IO=3a=3aBuffer/i/copy.md)
- [each](../method/IO=3a=3aBuffer/i/each.md)
- [each_byte](../method/IO=3a=3aBuffer/i/each_byte.md)
- [empty?](../method/IO=3a=3aBuffer/i/empty=3f.md)
- [get_string](../method/IO=3a=3aBuffer/i/get_string.md)
- [get_value](../method/IO=3a=3aBuffer/i/get_value.md)
- [get_values](../method/IO=3a=3aBuffer/i/get_values.md)
- [hexdump](../method/IO=3a=3aBuffer/i/hexdump.md)
- [inspect](../method/IO=3a=3aBuffer/i/inspect.md)
- [locked](../method/IO=3a=3aBuffer/i/locked.md)
- [locked?](../method/IO=3a=3aBuffer/i/locked=3f.md)
- [not!](../method/IO=3a=3aBuffer/i/not=21.md)
- [null?](../method/IO=3a=3aBuffer/i/null=3f.md)
- [pread](../method/IO=3a=3aBuffer/i/pread.md)
- [pwrite](../method/IO=3a=3aBuffer/i/pwrite.md)
- [read](../method/IO=3a=3aBuffer/i/read.md)
- [readonly?](../method/IO=3a=3aBuffer/i/readonly=3f.md)
- [set_string](../method/IO=3a=3aBuffer/i/set_string.md)
- [set_value](../method/IO=3a=3aBuffer/i/set_value.md)
- [set_values](../method/IO=3a=3aBuffer/i/set_values.md)
- [size](../method/IO=3a=3aBuffer/i/size.md)
- [slice](../method/IO=3a=3aBuffer/i/slice.md)
- [source](../method/IO=3a=3aBuffer/i/source.md)
- [to_s](../method/IO=3a=3aBuffer/i/to_s.md)
- [valid?](../method/IO=3a=3aBuffer/i/valid=3f.md)
- [values](../method/IO=3a=3aBuffer/i/values.md)
- [write](../method/IO=3a=3aBuffer/i/write.md)

## Constants

- [BIG_ENDIAN](../method/IO=3a=3aBuffer/c/BIG_ENDIAN.md)
- [HOST_ENDIAN](../method/IO=3a=3aBuffer/c/HOST_ENDIAN.md)
- [LITTLE_ENDIAN](../method/IO=3a=3aBuffer/c/LITTLE_ENDIAN.md)
- [NETWORK_ENDIAN](../method/IO=3a=3aBuffer/c/NETWORK_ENDIAN.md)
- [DEFAULT_SIZE](../method/IO=3a=3aBuffer/c/DEFAULT_SIZE.md)
- [EXTERNAL](../method/IO=3a=3aBuffer/c/EXTERNAL.md)
- [INTERNAL](../method/IO=3a=3aBuffer/c/INTERNAL.md)
- [MAPPED](../method/IO=3a=3aBuffer/c/MAPPED.md)
- [MAP_ALIGNMENT](../method/IO=3a=3aBuffer/c/MAP_ALIGNMENT.md)
- [PAGE_SIZE](../method/IO=3a=3aBuffer/c/PAGE_SIZE.md)
- [PRIVATE](../method/IO=3a=3aBuffer/c/PRIVATE.md)
- [READONLY](../method/IO=3a=3aBuffer/c/READONLY.md)
- [SHARED](../method/IO=3a=3aBuffer/c/SHARED.md)
- [VERSION](../method/IO=3a=3aBuffer/c/VERSION.md)
