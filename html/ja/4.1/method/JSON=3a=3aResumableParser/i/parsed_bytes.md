# JSON::ResumableParser#parsed_bytes

### def parsed_bytes -> Integer

現在のドキュメントのうち、解析器が読み込んだバイト数を返します。

この値は [JSON::ResumableParser#parse](../../../method/JSON=3a=3aResumableParser/i/parse.md) を呼んだときに更新されます。
完結していないドキュメントの場合は、まだ解析していない部分も含みます。
ドキュメントを解析し終えた場合は、次に `parse` を呼ぶまでそのドキュメントのバイト数を返します。

信頼できない入力を読み込むときに、ドキュメントの大きさを制限するのに使います。
解析し終えたドキュメントの大きさも確かめる場合は、`parse` が true を返すたびに調べます。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
['["aaaa",', ' "bbbb",', ' "cccc",'].each do |chunk|
  parser << chunk
  while parser.parse
    p parser.value
  end
  p parser.parsed_bytes
  raise "document too large" if parser.parsed_bytes > 20 # ~> RuntimeError: document too large
end
# => 8
#    16
#    24
```
