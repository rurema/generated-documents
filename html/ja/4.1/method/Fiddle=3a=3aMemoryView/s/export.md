# Fiddle::MemoryView.export

### def Fiddle::MemoryView.export(target, flags = Fiddle::MemoryView::SIMPLE) {|view| ... } -> object

`target` がエクスポートしたメモリビューを示す [Fiddle::MemoryView](../../../class/Fiddle=3a=3aMemoryView.md) を作り、ブロック引数として渡します。ブロックが終了すると [#release](../../../method/Fiddle=3a=3aMemoryView/i/release.md) を呼び、メモリビューを解放します。

ブロックの結果を返します。

- **param** `target` -- メモリビューをエクスポートするオブジェクトを指定します。

- **param** `flags` -- 要求するメモリビューの種類を、[Fiddle::MemoryView::WRITABLE](../../../method/Fiddle=3a=3aMemoryView/c/WRITABLE.md) などの定数で指定します。省略した場合は [Fiddle::MemoryView::SIMPLE](../../../method/Fiddle=3a=3aMemoryView/c/SIMPLE.md) です。
               [Fiddle::Pointer](../../../class/Fiddle=3a=3aPointer.md) がエクスポートできるのは、`SIMPLE` と `WRITABLE` を指定した場合だけです。

- **raise** `ArgumentError` -- メモリビューを取得できない場合に発生します。

- **raise** `LocalJumpError` -- ブロックを渡さなかった場合に発生します。
