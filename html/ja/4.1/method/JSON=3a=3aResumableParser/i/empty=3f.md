# JSON::ResumableParser#empty?

### def empty? -> bool

未解析のデータ、組み立て中のドキュメント、取り出していない値のいずれもなければ true を返します。

入力を最後まで読み込んだ後に呼び出して、途中で切れたドキュメントがないかを調べるのに使います。

```ruby title="例 途中で切れた入力を検出する"
require "json"
require "stringio"

io = StringIO.new(%([1]\n{"a": 2}\n[3))
parser = JSON::ResumableParser.new
while chunk = io.read(4)
  parser << chunk
  while parser.parse
    p parser.value
  end
end
p parser.empty?
# => [1]
#    {"a" => 2}
#    false
```
