# Prism::Source#find_line

### def find_line(byte_offset) -> Integer

byte_offset の位置がある行の、[Prism::Source#offsets](../../../method/Prism=3a=3aSource/i/offsets.md) 配列上でのインデックス(0 起点)を二分探索で求めます。

実際の行番号(1 起点)ではなく、内部で保持している配列上のインデックスを返す点に注意してください。実際の行番号を得たい場合は [Prism::Source#line](../../../method/Prism=3a=3aSource/i/line.md) を使ってください。[Prism::Source#line](../../../method/Prism=3a=3aSource/i/line.md)・[Prism::Source#line_start](../../../method/Prism=3a=3aSource/i/line_start.md)・[Prism::Source#line_end](../../../method/Prism=3a=3aSource/i/line_end.md) が内部でこのメソッドを使用します。

- **param** `byte_offset` -- バイトオフセットを指定します。

```ruby title="例"
require "prism"

source = Prism.parse("foo = 1\nbar = 2\n").source
p source.find_line(9) # => 1
p source.line(9)      # => 2
```

- **SEE** [Prism::Source#line](../../../method/Prism=3a=3aSource/i/line.md)
