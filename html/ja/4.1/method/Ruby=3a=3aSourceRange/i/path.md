# Ruby::SourceRange#path

### def path -> String

`self` に対応する呼び出し可能オブジェクトのソースパスを返します。

[Proc#source_location](../../../method/Proc/i/source_location.md) や [Method#source_location](../../../method/Method/i/source_location.md) が返す配列の最初の要素と同じものです。

```ruby title="例"
range = eval("proc {}", binding, "/tmp/sample.rb", 10).source_range
p range.path # => "/tmp/sample.rb"
```

- **SEE** [Ruby::SourceRange#absolute_path](../../../method/Ruby=3a=3aSourceRange/i/absolute_path.md)
