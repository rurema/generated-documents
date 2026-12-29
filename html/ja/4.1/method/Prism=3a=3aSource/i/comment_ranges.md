# Prism::Source#comment_ranges

### def comment_ranges -> Array

[Prism::Source#comment_attachments](../../../method/Prism=3a=3aSource/i/comment_attachments.md) の中での、各ノードのコメントの範囲を表す整数の配列を返します。

`node_id` 番目の要素がそのノードのコメントの開始位置、`node_id + 1` 番目の要素が終了位置(その位置は含まない)を表します。それ以外の要素は nil です。`attach_comments: true` を指定して解析した場合だけ値が入り、指定しなかった場合は空配列です。
