# RDoc::Markup#regexp_handlings

### def regexp_handlings -> [[Regexp, Symbol]]

[RDoc::Markup#add_regexp_handling](../../../method/RDoc=3a=3aMarkup/i/add_regexp_handling.md) で登録した正規表現と名前の組の配列を返します。

```ruby title="例"
require 'rdoc'

m = RDoc::Markup.new
m.add_regexp_handling(/\b([A-Z][a-z]+[A-Z]\w+)/, :WIKIWORD)
p m.regexp_handlings
# => [[/\b([A-Z][a-z]+[A-Z]\w+)/, :WIKIWORD]]
```
