# String#bitwise_xor!

### def bitwise_xor!(other) -> self

`self` の各バイトを、それぞれのバイトと `other` の対応するバイトとのビット単位の XOR で破壊的に置き換えます。

`self` を返します。

`other` は `to_str` メソッドで文字列に変換されます。`self` の文字エンコーディングは変更されません。

- **param** `other` -- 演算の相手を文字列で指定します。`self` と同じバイト数でなければなりません。
- **return** -- `self` を返します。
- **raise** `ArgumentError` -- `self` と `other` の長さ(バイト数)が異なる場合に発生します。
- **raise** `FrozenError` -- `self` が凍結されている場合に発生します。

```ruby title="例"
s = "\xF0".b
p s.bitwise_xor!("\xCC") # => "<"
p s                      # => "<"
```

- **SEE** [String#bitwise_xor](../../../method/String/i/bitwise_xor.md)
