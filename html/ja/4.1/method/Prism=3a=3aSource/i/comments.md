# Prism::Source#comments

### def comments -> Array

解析中に見つかったコメント([Prism::Comment](../../../class/Prism=3a=3aComment.md) のサブクラスのインスタンス)の配列を返します。

[Prism::Result#comments](../../../method/Prism=3a=3aResult/i/comments.md) はこの値を返します。`attach_comments: true` を指定して解析した場合は、開始位置の順に並びます。

```ruby title="例"
require "prism"

source = Prism.parse("a = 1 # trailing\n# alone\n").source
p source.comments.map(&:slice)
# => ["# trailing", "# alone"]
```

- **SEE** [Prism::Result#comments](../../../method/Prism=3a=3aResult/i/comments.md)
