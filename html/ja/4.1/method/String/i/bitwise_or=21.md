# String#bitwise_or!

### def bitwise_or!(other) -> self

`self` の各バイトを、それぞれのバイトと `other` の対応するバイトとのビット単位の OR で破壊的に置き換えます。

`self` を返します。

`other` は `to_str` メソッドで文字列に変換されます。`self` の文字エンコーディングは変更されません。

- **param** `other` -- 演算の相手を文字列で指定します。`self` と同じバイト数でなければなりません。
- **return** -- `self` を返します。
- **raise** `ArgumentError` -- `self` と `other` の長さ(バイト数)が異なる場合に発生します。
- **raise** `FrozenError` -- `self` が凍結されている場合に発生します。

```ruby title="例"
s = "\xF0".b
p s.bitwise_or!("\x0C") # => "\xFC"
p s                     # => "\xFC"
```

- **SEE** [String#bitwise_or](../../../method/String/i/bitwise_or.md)
