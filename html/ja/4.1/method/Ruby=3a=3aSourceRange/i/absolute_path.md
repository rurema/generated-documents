# Ruby::SourceRange#absolute_path

### def absolute_path -> String | nil

`self` に対応する呼び出し可能オブジェクトの絶対パスを返します。

eval したコードなど、ソースが絶対パスを持たない場合は nil を返します。

```ruby title="例"
range = eval("proc {}", binding, "/tmp/sample.rb", 10).source_range
p range.absolute_path # => nil
```

- **SEE** [Ruby::SourceRange#path](../../../method/Ruby=3a=3aSourceRange/i/path.md)
