# String#bitwise_and

### def bitwise_and(other) -> String

`self` と `other` の各バイトのビット単位の AND を計算した新しい文字列を返します。

`other` は `to_str` メソッドで文字列に変換されます。返される文字列の文字エンコーディングは ASCII-8BIT になります。

- **param** `other` -- 演算の相手を文字列で指定します。`self` と同じバイト数でなければなりません。
- **return** -- AND を計算した新しい文字列を返します。
- **raise** `ArgumentError` -- `self` と `other` の長さ(バイト数)が異なる場合に発生します。

```ruby title="例"
p "\xF0".b.bitwise_and("\xCC") # => "\xC0"
```

- **SEE** [String#bitwise_and!](../../../method/String/i/bitwise_and=21.md), [String#bitwise_or](../../../method/String/i/bitwise_or.md), [String#bitwise_xor](../../../method/String/i/bitwise_xor.md)
