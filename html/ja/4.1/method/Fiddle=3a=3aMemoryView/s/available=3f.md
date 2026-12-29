# Fiddle::MemoryView.available?

### def Fiddle::MemoryView.available?(target) -> bool

`target` がメモリビューをエクスポートできる場合は true を、そうでない場合は false を返します。

- **param** `target` -- 調べるオブジェクトを指定します。

```ruby title="例"
require "fiddle"

p Fiddle::MemoryView.available?(Fiddle::Pointer["Hello"]) # => true
p Fiddle::MemoryView.available?("Hello")                  # => false
```
