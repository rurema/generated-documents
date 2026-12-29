# Ruby::SourceRange#end_column

### def end_column -> Integer

この範囲が終了するバイト単位の桁を返します。

0 から数えます。

呼び出し可能オブジェクトの `end` を越えて続くヒアドキュメントは範囲に含まれないことに注意してください。最後のヒアドキュメントまでの範囲を得たい場合は、`Prism.find` に `Proc`・`Method`・`UnboundMethod` を渡した結果から、子ノードの終了行・終了桁の最大値を計算してください。

```ruby title="例"
pr = proc { <<~HEREDOC }
  heredoc
  contents
HEREDOC
p pr.source_range.end_column # => 24
```

- **SEE** [Ruby::SourceRange#end_line](../../../method/Ruby=3a=3aSourceRange/i/end_line.md)
