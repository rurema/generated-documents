# Prism::Node#comments

### def comments -> [Prism::Comment]

このノードに関連付けられたコメントの配列を、開始位置の順に返します。

コメントが関連付けられるのは、[Prism?.parse](../../../method/Prism/m/parse.md) などに `attach_comments: true` を指定して解析した場合だけです。指定しなかった場合は空配列です。

```ruby title="例"
require "prism"

result = Prism.parse("a = 1 # trailing\n", attach_comments: true)
node = result.value.statements.body[0]
p node.comments.map(&:slice) # => ["# trailing"]
```

- **SEE** [Prism::Source#comments_for](../../../method/Prism=3a=3aSource/i/comments_for.md)
