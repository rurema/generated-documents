# class Fiddle::Pointer < Object

メモリ領域を表すクラスです。C 言語のポインタに相当します。

Ruby 2.2 で削除された dl の DL::CPtr に対応します。
DL::CPtrとほぼ同じインターフェースを持ちます。

### メモリビュー

[Fiddle::Pointer](../class/Fiddle=3a=3aPointer.md) は [spec/memory_view](../doc/spec=2fmemory_view.md) をエクスポートします。

1 次元のバイト列としてエクスポートされます。既定では読み込み専用です。

[rb_memory_view_get](../function/rb_memory_view_get.md) に `RUBY_MEMORY_VIEW_WRITABLE` フラグを渡すことで書き込み可能なメモリビューがエクスポートされます。元々のメモリ領域の書き込み可能性は検証されないため、自分で保証する必要があります。

`RUBY_MEMORY_VIEW_SIMPLE` と `RUBY_MEMORY_VIEW_WRITABLE` 以外のフラグを指定するとエクスポートに失敗します。

## Class Methods

- [\[\]](../method/Fiddle=3a=3aPointer/s/=5b=5d.md)
- [to_ptr](../method/Fiddle=3a=3aPointer/s/to_ptr.md)
- [malloc](../method/Fiddle=3a=3aPointer/s/malloc.md)
- [new](../method/Fiddle=3a=3aPointer/s/new.md)

## Instance Methods

- [+](../method/Fiddle=3a=3aPointer/i/=2b.md)
- [+@](../method/Fiddle=3a=3aPointer/i/=2b=40.md)
- [ptr](../method/Fiddle=3a=3aPointer/i/ptr.md)
- [-](../method/Fiddle=3a=3aPointer/i/=2d.md)
- [-@](../method/Fiddle=3a=3aPointer/i/=2d=40.md)
- [ref](../method/Fiddle=3a=3aPointer/i/ref.md)
- [<=>](../method/Fiddle=3a=3aPointer/i/=3c=3d=3e.md)
- [==](../method/Fiddle=3a=3aPointer/i/=3d=3d.md)
- [eql?](../method/Fiddle=3a=3aPointer/i/eql=3f.md)
- [\[\]](../method/Fiddle=3a=3aPointer/i/=5b=5d.md)
- [\[\]=](../method/Fiddle=3a=3aPointer/i/=5b=5d=3d.md)
- [free](../method/Fiddle=3a=3aPointer/i/free.md)
- [free=](../method/Fiddle=3a=3aPointer/i/free=3d.md)
- [null?](../method/Fiddle=3a=3aPointer/i/null=3f.md)
- [size](../method/Fiddle=3a=3aPointer/i/size.md)
- [size=](../method/Fiddle=3a=3aPointer/i/size=3d.md)
- [to_i](../method/Fiddle=3a=3aPointer/i/to_i.md)
- [to_int](../method/Fiddle=3a=3aPointer/i/to_int.md)
- [to_s](../method/Fiddle=3a=3aPointer/i/to_s.md)
- [to_str](../method/Fiddle=3a=3aPointer/i/to_str.md)
- [to_value](../method/Fiddle=3a=3aPointer/i/to_value.md)
