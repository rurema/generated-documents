# Ruby::SourceRange#start_line

### def start_line -> Integer

この範囲が開始する行番号を返します。

1 から数えます。

```ruby title="例"
range = eval("proc {}", binding, "/tmp/sample.rb", 10).source_range
p range.start_line # => 10
```

- **SEE** [Ruby::SourceRange#end_line](../../../method/Ruby=3a=3aSourceRange/i/end_line.md)
