# Method#source_range

### def source_range -> Ruby::SourceRange | nil

このメソッドに対応する [Ruby::SourceRange](../../../class/Ruby=3a=3aSourceRange.md) を返します。

メソッドが Ruby で定義されていない(C で実装されている)場合や、ソースパスを持たない場合は nil を返します。

返される `Ruby::SourceRange` には、ソースパス、(可能なら)絶対パス、開始・終了の行番号とバイト単位の桁番号が含まれます。

```ruby title="例"
# ------- /tmp/foo.rb ---------
class Foo
  def foo; end
end
# ----- end of /tmp/foo.rb ----

require '/tmp/foo'

range = Foo.new.method(:foo).source_range
p range.path          # => "/tmp/foo.rb"
p range.absolute_path # => "/tmp/foo.rb"
p range.start_line    # => 2

p method(:puts).source_range # => nil
```

- **SEE** [Method#source_location](../../../method/Method/i/source_location.md), [Method#syntax_tree](../../../method/Method/i/syntax_tree.md)
