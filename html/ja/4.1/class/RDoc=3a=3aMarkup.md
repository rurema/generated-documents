# class RDoc::Markup < Object

RDoc 形式のドキュメントを目的の形式に変換するためのクラスです。

例:

```ruby
require 'rdoc'
require 'rdoc/markup/to_html'

h = RDoc::Markup::ToHtml.new
p h.convert("*bold*")
# => "\n<p><strong>bold</strong></p>\n"
```

独自のフォーマットを行うようにパーサを拡張する事もできます。


```ruby title="例"
require 'rdoc'
require 'rdoc/markup/to_html'

class WikiHtml < RDoc::Markup::ToHtml
  def initialize(...)
    super
    # WikiWord を追加。
    @markup.add_regexp_handling(/\b([A-Z][a-z]+[A-Z]\w+)/, :WIKIWORD)
  end

  # WikiWord のフォントを赤く表示。
  def handle_regexp_WIKIWORD(text)
    "<font color=red>" + text + "</font>"
  end
end

p WikiHtml.new.convert("see WikiWord here")
# => "\n<p>see <font color=red>WikiWord</font> here</p>\n"
```


変換する形式を変更する場合、フォーマッタ(例. [RDoc::Markup::ToHtml](../class/RDoc=3a=3aMarkup=3a=3aToHtml.md))
を変更、拡張する必要があります。

## Class Methods

- [new](../method/RDoc=3a=3aMarkup/s/new.md)

## Instance Methods

- [add_regexp_handling](../method/RDoc=3a=3aMarkup/i/add_regexp_handling.md)
- [convert](../method/RDoc=3a=3aMarkup/i/convert.md)
- [regexp_handlings](../method/RDoc=3a=3aMarkup/i/regexp_handlings.md)

## Constants

- [LABEL_LIST_RE](../method/RDoc=3a=3aMarkup/c/LABEL_LIST_RE.md)
- [SIMPLE_LIST_RE](../method/RDoc=3a=3aMarkup/c/SIMPLE_LIST_RE.md)
- [SPACE](../method/RDoc=3a=3aMarkup/c/SPACE.md)
