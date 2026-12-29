# Ruby::SourceRange#inspect

### def inspect -> String

[Ruby::SourceRange#absolute_path](../../../method/Ruby=3a=3aSourceRange/i/absolute_path.md) が利用できればそれを、そうでなければ [Ruby::SourceRange#path](../../../method/Ruby=3a=3aSourceRange/i/path.md) を使い、開始・終了の座標とあわせて人間が読みやすい形式の文字列にして返します。

```ruby title="例"
range = eval("proc {}", binding, "/tmp/sample.rb", 10).source_range
p range.inspect # => "#<Ruby::SourceRange /tmp/sample.rb:(10,5)-(10,7)>"
```
