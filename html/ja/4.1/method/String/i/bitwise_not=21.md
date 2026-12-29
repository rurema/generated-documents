# String#bitwise_not!

### def bitwise_not! -> self

`self` の各バイトをビット反転した値に破壊的に置き換えます。

`self` を返します。

`self` の文字エンコーディングは変更されません。

- **return** -- `self` を返します。
- **raise** `FrozenError` -- `self` が凍結されている場合に発生します。

```ruby title="例"
s = "\x00\xAA".b
p s.bitwise_not! # => "\xFFU"
p s              # => "\xFFU"
```

- **SEE** [String#bitwise_not](../../../method/String/i/bitwise_not.md)
