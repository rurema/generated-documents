# JSON::ParserError#json_path

### def json_path -> String | nil

パースエラーが発生した位置を、JSON ドキュメント中の位置を表す JSONPath 形式の文字列
(例: `$.foo[0].bar`)で返します。キーが重複しているというエラーの場合は、
重複しているキーの位置を指します。

```ruby title="例"
require "json"

begin
  JSON.parse('{"articles": [ { "title": invalid } ]}')
rescue JSON::ParserError => error
  p error.json_path # => "$.articles[0].title"
end
```
