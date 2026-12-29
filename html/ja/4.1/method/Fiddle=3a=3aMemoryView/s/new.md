# Fiddle::MemoryView.new

### def Fiddle::MemoryView.new(target, flags = Fiddle::MemoryView::SIMPLE) -> Fiddle::MemoryView

`target` がエクスポートしたメモリビューを保持し、 Ruby レイヤから各メンバにアクセスできるようにします。

- **param** `target` -- メモリビューをエクスポートするオブジェクトを指定します。

- **param** `flags` -- 要求するメモリビューの種類を、[Fiddle::MemoryView::WRITABLE](../../../method/Fiddle=3a=3aMemoryView/c/WRITABLE.md) などの定数で指定します。省略した場合は [Fiddle::MemoryView::SIMPLE](../../../method/Fiddle=3a=3aMemoryView/c/SIMPLE.md) です。
               [Fiddle::Pointer](../../../class/Fiddle=3a=3aPointer.md) がエクスポートできるのは、`SIMPLE` と `WRITABLE` を指定した場合だけです。

- **raise** `ArgumentError` -- メモリビューを取得できない場合に発生します。

```ruby title="例: 書き込み可能なメモリビュー"
require "fiddle"

ptr = Fiddle::Pointer["Hello"]
view = Fiddle::MemoryView.new(ptr)
p view.readonly? # => true
view.release

view = Fiddle::MemoryView.new(ptr, Fiddle::MemoryView::WRITABLE)
p view.readonly? # => false
view.release
```
