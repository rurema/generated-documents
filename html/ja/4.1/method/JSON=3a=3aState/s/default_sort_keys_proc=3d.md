# JSON::State.default_sort_keys_proc=

### def JSON::State.default_sort_keys_proc=(prc)

`sort_keys=` に真を指定したときに使用する、デフォルトの並べ替え用 `Proc` を設定します。

- **param** `prc` -- ハッシュを引数に取り、並べ替えたハッシュを返す `Proc` を指定します。

- **raise** `TypeError` -- `prc` が `Proc` でない場合に発生します。

```ruby title="例"
require "json"

JSON::State.default_sort_keys_proc = ->(hash) { hash.sort.to_h }
state = JSON::State.new(sort_keys: true)
p JSON.generate({b: 1, a: 2}, state) # => "{\"a\":2,\"b\":1}"
```

- **SEE** [JSON::State#sort_keys=](../../../method/JSON=3a=3aState/i/sort_keys=3d.md)
