# String#bitwise_not

### def bitwise_not -> String

`self` の各バイトのビットを反転した新しい文字列を返します。

返される文字列の文字エンコーディングは ASCII-8BIT になります。

- **return** -- ビットを反転した新しい文字列を返します。

```ruby title="例"
p "\x00\xAA".b.bitwise_not # => "\xFFU"
```

- **SEE** [String#bitwise_not!](../../../method/String/i/bitwise_not=21.md)
