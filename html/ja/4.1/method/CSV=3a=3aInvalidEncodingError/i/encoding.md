# CSV::InvalidEncodingError#encoding

### def encoding -> Encoding

パースしようとした入力のエンコーディングを返します。

[IO](../../../class/IO.md) から読み込んだデータを内部エンコーディングへ変換できなかった場合は、変換先の内部エンコーディングを返します。

```ruby title="例"
require "csv"

begin
  CSV.parse("a,b\n\x81,1\n".force_encoding("Shift_JIS"))
rescue CSV::InvalidEncodingError => e
  p e.encoding # => #<Encoding:Shift_JIS>
  p e.lineno   # => 2
end
```


```ruby title="例: 内部エンコーディングへ変換できない場合"
require "csv"

File.write("test.csv", "a,b\nあ,1\n")
begin
  CSV.read("test.csv", encoding: "UTF-8:ISO-8859-1")
rescue CSV::InvalidEncodingError => e
  p e.message  # => "Undefined conversion of U+3042 from UTF-8 to ISO-8859-1 in line 2."
  p e.encoding # => #<Encoding:ISO-8859-1>
end
```
