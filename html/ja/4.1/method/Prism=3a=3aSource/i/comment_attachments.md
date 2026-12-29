# Prism::Source#comment_attachments

### def comment_attachments -> Array

各ノードに関連付けられたコメントを、ノードの `node_id` の順にまとめた配列を返します。

`attach_comments: true` を指定して解析した場合だけ値が入り、指定しなかった場合は空配列です。特定のノードのコメントを得るには [Prism::Node#comments](../../../method/Prism=3a=3aNode/i/comments.md) や [Prism::Source#comments_for](../../../method/Prism=3a=3aSource/i/comments_for.md) を使ってください。
