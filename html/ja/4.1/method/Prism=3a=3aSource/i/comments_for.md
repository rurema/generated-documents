# Prism::Source#comments_for

### def comments_for(node_id) -> Array

`node_id` で指定したノードに関連付けられたコメントの配列を、開始位置の順に返します。

`attach_comments: true` を指定して解析しなかった場合や、コメントが関連付けられていないノードの場合は空配列です。

- **param** `node_id` -- ノードの [Prism::Node#node_id](../../../method/Prism=3a=3aNode/i/node_id.md) を指定します。

```ruby title="例"
require "prism"

result = Prism.parse("a = 1 # trailing\n", attach_comments: true)
node = result.value.statements.body[0]
p result.source.comments_for(node.node_id).map(&:slice)
# => ["# trailing"]
```

- **SEE** [Prism::Node#comments](../../../method/Prism=3a=3aNode/i/comments.md)
