# Shellwords?.shellwords

### module_function def shellsplit(line) -> [String]
### module_function def shellwords(line) -> [String]

Bourne シェルの単語分割規則に従った空白区切りの単語分割を行い、単語 (文字列) の配列を返します。

空白、シングルクォート (')、ダブルクォート (")、バックスラッシュ (\)
を解釈します。

クォートの外やダブルクォートの中にあるバックスラッシュと改行の組は、行継続として取り除きます。
シングルクォートの中では取り除きません。
行継続だけが空白で区切られて現れても、それが単語になることはありません。
バックスラッシュの直後が CRLF の場合は行継続として扱いません。

- **param** `line` -- 分割の対象となる文字列を指定します。
- **return** -- 分割結果の各文字列を要素とする配列を返します。
- **raise** `ArgumentError` -- 引数の中に対でないシングルクォートまたはダブルクォートが現れた場合に発生します。

```ruby title="例"
require 'shellwords'
    
p Shellwords.shellwords(%q{  foo bar "foo bar"\ baz 'foo bar'  })
# => ["foo", "bar", "foo bar baz", "foo bar"]
     
p Shellwords.shellwords(%q{  A B C "D E F" "G","H I"  })
# => ["A", "B", "C", "D E F", "G,H I"]

# 行継続
p Shellwords.shellwords("foo \\\nbar")      # => ["foo", "bar"]
p Shellwords.shellwords("foo\\\nbar")       # => ["foobar"]
p Shellwords.shellwords("foo \\\n bar")     # => ["foo", "bar"]
p Shellwords.shellwords("\"foo\\\nbar\"")   # => ["foobar"]
p Shellwords.shellwords("'foo\\\nbar'")     # => ["foo\\\nbar"]
```
