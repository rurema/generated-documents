# Ruby::SourceRange#start_column

### def start_column -> Integer

この範囲が開始するバイト単位の桁を返します。

0 から数えます。

lambda の範囲は `->` から、ブロックの範囲は `{` または `do` から、メソッドの範囲は `def` から始まります。

```ruby title="例"
l = -> {}
p l.source_range.start_column # => 4

pr = proc {}
p pr.source_range.start_column # => 10

meth = method(def m = 42)
p meth.source_range.start_column # => 14
```

- **SEE** [Ruby::SourceRange#end_column](../../../method/Ruby=3a=3aSourceRange/i/end_column.md)
