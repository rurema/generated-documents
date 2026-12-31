# class JSON::ResumableParser < Object

JSON のドキュメントを少しずつ与えながら解析するためのクラスです。

ソケットから読み込む場合のように、ドキュメントが分割されて届くときに使います。
[JSON::ResumableParser#<<](../method/JSON=3a=3aResumableParser/i/=3c=3c.md) で文字列を追加し、[JSON::ResumableParser#parse](../method/JSON=3a=3aResumableParser/i/parse.md) が true を返したら [JSON::ResumableParser#value](../method/JSON=3a=3aResumableParser/i/value.md) で結果を取り出します。
ドキュメントの途中で文字列が終わった場合は `parse` が false を返し、続きを追加してから再び `parse` を呼ぶと解析が再開されます。

```ruby title="例"
require "json"

parser = JSON::ResumableParser.new
parser << '{"user": "george", "role": "ad'
p parser.parse         # => false
p parser.partial_value # => {"user" => "george", "role" => nil}
p parser.rest          # => "\"ad"

parser << 'min"} [1, 2, 3]'
p parser.parse # => true
p parser.value # => {"user" => "george", "role" => "admin"}
p parser.parse # => true
p parser.value # => [1, 2, 3]
p parser.parse # => false
```

複数のドキュメントは区切りなしで続けても解析できますが、空白か改行で区切ることを強く推奨します。
区切りがないと、数値はどこまでがひとつの値なのかがあいまいになるためです。
数値は、後ろに何か文字が続くまで解析し終えたとはみなされません。

```ruby title="例 数値は後ろに何か続くまで完結しない"
require "json"

parser = JSON::ResumableParser.new
parser << "123"
p parser.parse # => false
parser << " "
p parser.parse # => true
p parser.value # => 123
```

完結していないドキュメントは全体がバッファに保持され、大きさに上限はありません。
信頼できない入力を読み込む場合は、与えるデータの量や、ドキュメントが完結するまで待つ時間を呼び出し側で制限する必要があります。
大きさの制限には [JSON::ResumableParser#parsed_bytes](../method/JSON=3a=3aResumableParser/i/parsed_bytes.md) が使えます。

```ruby title="例 ドキュメントが完結するまでの時間を制限する"
require "json"

DOCUMENT_TIMEOUT = 5 # 秒
reader, writer = IO.pipe
writer << %([1]\n{"a": 2}\n)
writer.close

parser = JSON::ResumableParser.new
deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + DOCUMENT_TIMEOUT
loop do
  case chunk = reader.read_nonblock(4096, exception: false)
  when :wait_readable
    timeout = deadline - Process.clock_gettime(Process::CLOCK_MONOTONIC)
    if timeout <= 0 || !reader.wait_readable(timeout)
      raise "document took too long"
    end
  when nil
    break # EOF
  else
    parser << chunk
    while parser.parse
      p parser.value
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + DOCUMENT_TIMEOUT
    end
  end
end
# => [1]
#    {"a" => 2}
```

解析器は `dup` や `clone` で複製できません。

## Class Methods

- [new](../method/JSON=3a=3aResumableParser/s/new.md)

## Instance Methods

- [<<](../method/JSON=3a=3aResumableParser/i/=3c=3c.md)
- [clear](../method/JSON=3a=3aResumableParser/i/clear.md)
- [empty?](../method/JSON=3a=3aResumableParser/i/empty=3f.md)
- [eos?](../method/JSON=3a=3aResumableParser/i/eos=3f.md)
- [parse](../method/JSON=3a=3aResumableParser/i/parse.md)
- [parsed_bytes](../method/JSON=3a=3aResumableParser/i/parsed_bytes.md)
- [partial_value](../method/JSON=3a=3aResumableParser/i/partial_value.md)
- [partial_value?](../method/JSON=3a=3aResumableParser/i/partial_value=3f.md)
- [rest](../method/JSON=3a=3aResumableParser/i/rest.md)
- [value](../method/JSON=3a=3aResumableParser/i/value.md)
- [value?](../method/JSON=3a=3aResumableParser/i/value=3f.md)
