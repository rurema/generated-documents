# Prism::Source#replace_checksum

### def replace_checksum(checksum) -> ()

チェックサムを `checksum` に置き換えます。

- **param** `checksum` -- 新しいチェックサムを指定します。

```ruby title="例"
require "prism"

source = Prism.parse("1 + 2").source
source.replace_checksum(42)
p source.checksum
# => 42
```

- **SEE** [Prism::Source#checksum](../../../method/Prism=3a=3aSource/i/checksum.md)
