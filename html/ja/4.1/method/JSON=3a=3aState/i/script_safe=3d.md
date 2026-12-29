# JSON::State#script_safe=

### def script_safe -> bool
### def script_safe? -> bool
### def script_safe=(enable)

生成する JSON 形式の文字列中の `<script`、`</script`、`<!--` の先頭の `<` をエスケープするかどうかを取得・設定します。
真を指定すると、これらの先頭の `<` を、大文字小文字を区別せずに `\u003c` としてエスケープします。
スラッシュ(`/`)や U+2028, U+2029 はエスケープしません。


- **param** `enable` -- 真を指定するとエスケープを有効にします。偽を指定すると無効にします。

```ruby title="例"
require "json"

state = JSON::State.new(script_safe: true)
p state.script_safe?            # => true
p JSON.generate(["</script>"], state) # => "[\"\\u003c/script>\"]"
```
