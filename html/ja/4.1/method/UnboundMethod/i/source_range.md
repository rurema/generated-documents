# UnboundMethod#source_range

### def source_range -> Ruby::SourceRange | nil

このメソッドに対応する [Ruby::SourceRange](../../../class/Ruby=3a=3aSourceRange.md) を返します。

メソッドが Ruby で定義されていない(C で実装されている)場合や、ソースパスを持たない場合は nil を返します。

[Method#unbind](../../../method/Method/i/unbind.md) で得られた `UnboundMethod` は、元の `Method` と同じ範囲を返します。

```ruby title="例"
# ------- /tmp/foo.rb ---------
class Foo
  def foo; end
end
# ----- end of /tmp/foo.rb ----

require '/tmp/foo'

range = Foo.instance_method(:foo).source_range
p range.path          # => "/tmp/foo.rb"
p range.absolute_path # => "/tmp/foo.rb"
p range.start_line    # => 2

p Time.instance_method(:zone).source_range # => nil
```

- **SEE** [UnboundMethod#source_location](../../../method/UnboundMethod/i/source_location.md), [Method#source_range](../../../method/Method/i/source_range.md)
