# JSON::ResumableParser#eos?

### def eos? -> bool

バッファの内容をすべて読み終えていれば true を返します。

true であっても、ドキュメントが完結しているとは限りません。
入力全体を処理し終えたかどうかは [JSON::ResumableParser#empty?](../../../method/JSON=3a=3aResumableParser/i/empty=3f.md) で調べます。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << '{"a":'
p parser.eos?   # => false
p parser.parse  # => false
p parser.eos?   # => true
p parser.empty? # => false
```
