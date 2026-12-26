# URI.decode_www_form

### def URI.decode_www_form(str, enc=Encoding::UTF_8, separator: '&', use__charset_: false, isindex: false) -> [[String, String]]

文字列から URL-encoded form data をデコードします。

application/x-www-form-urlencoded 形式のデータをデコードし、
[key, value] という形の配列の配列を返します。

enc で指定したエンコーディングの文字列がパーセントエンコードされたものとみなし、エンコーディングを付加します。

このメソッドは
<https://url.spec.whatwg.org/#concept-urlencoded-parser>
にもとづいて実装されています。
そのため既定では「&」区切りのみに対応していて、「;」区切りには対応していません(`separator` で区切りを変えられます)。

```ruby
require 'uri'
ary = URI.decode_www_form("a=1&a=2&b=3")
p ary                 # => [['a', '1'], ['a', '2'], ['b', '3']]
p ary.assoc('a').last # => '1'
p ary.assoc('b').last # => '3'
p Hash[ary]           # => {"a" => "2", "b" => "3"}
```

`separator` を指定すると、「&」以外の文字列でペアを区切れます。

```ruby
require 'uri'
p URI.decode_www_form('foo=0--bar=1--baz', separator: '--')
# => [["foo", "0"], ["bar", "1"], ["baz", ""]]
p URI.decode_www_form('a=1;b=2', separator: ';')
# => [["a", "1"], ["b", "2"]]
```

`isindex` に真を与えると、最初のペアに「=」がない場合に、その文字列を値、キーを空文字列としたペアとして扱います。

```ruby
require 'uri'
p URI.decode_www_form('hello&a=1')                  # => [["hello", ""], ["a", "1"]]
p URI.decode_www_form('hello&a=1', isindex: true)   # => [["", "hello"], ["a", "1"]]
```

`use__charset_` に真を与えると、キーが `_charset_` で値が有効なエンコーディング名であるペアがあった場合に、`enc` の代わりにそのエンコーディングを使います。

```ruby
require 'uri'
ary = URI.decode_www_form('_charset_=euc-jp&b=%A4%A2', use__charset_: true)
p ary.last.last.encoding.name # => "CP51932"
```

- **param** `str` -- デコード対象の文字列
- **param** `enc` -- エンコーディング
- **param** `separator` -- ペアの区切りとなる文字列。デフォルトは `'&'` です
- **param** `use__charset_` -- 真を与えると、`_charset_` というキーのペアの値を、エンコーディングとして使います。デフォルトは `false` です
- **param** `isindex` -- 真を与えると、最初のペアが「=」を含まない場合に、キーが空文字列で値がその文字列のペアにします。デフォルトは `false` です
- **raise** `ArgumentError` -- `str` が ASCII 文字以外を含む場合に発生します
- **SEE** [URI.decode_www_form_component](../../../method/URI/s/decode_www_form_component.md), [URI.encode_www_form](../../../method/URI/s/encode_www_form.md)
