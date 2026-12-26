# URI::FTP::TYPECODE

### const TYPECODE -> [String]

typecode として指定できる文字列の配列です。

  - "a" は、テキストファイル(FTP コマンドが ASCII)を表します。
  - "i" は、バイナリファイル(FTP コマンドが IMAGE)を表します。
  - "d" は、ディレクトリの内容を表示することを表します。

```ruby title="例"
require 'uri'
p URI::FTP::TYPECODE # => ["a", "i", "d"]
```
