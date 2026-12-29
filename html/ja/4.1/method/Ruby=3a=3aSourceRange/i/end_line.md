# Ruby::SourceRange#end_line

### def end_line -> Integer

この範囲が終了する行番号を返します。

1 から数えます。

呼び出し可能オブジェクトの `end` を越えて続くヒアドキュメントは範囲に含まれないことに注意してください。最後のヒアドキュメントまでの範囲を得たい場合は、`Prism.find` に `Proc`・`Method`・`UnboundMethod` を渡した結果から、子ノードの終了行・終了桁の最大値を計算してください。

```ruby title="例"
pr = proc { <<~HEREDOC }
  heredoc
  contents
HEREDOC
p pr.source_range.end_line # => 1
```

- **SEE** [Ruby::SourceRange#end_column](../../../method/Ruby=3a=3aSourceRange/i/end_column.md)
