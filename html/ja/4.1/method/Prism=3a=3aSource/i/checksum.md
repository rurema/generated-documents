# Prism::Source#checksum

### def checksum -> Integer | nil

ソースコードの内容が変わったかどうかを素早く判定するために使える、ソースコードのチェックサムを返します。

[Prism::Source.for](../../../method/Prism=3a=3aSource/s/for.md) に `checksum` を指定せずに作成した場合は nil です。

```ruby title="例"
require "prism"

a = Prism.parse("1 + 2").source
b = Prism.parse("1 + 2").source
c = Prism.parse("1 + 3").source
p a.checksum == b.checksum # => true
p a.checksum == c.checksum # => false
```
