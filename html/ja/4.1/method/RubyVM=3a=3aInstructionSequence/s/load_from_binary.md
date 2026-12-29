# RubyVM::InstructionSequence.load_from_binary

### def RubyVM::InstructionSequence.load_from_binary(binary) -> RubyVM::InstructionSequence
### def RubyVM::InstructionSequence.load_from_binary(binary, file) -> RubyVM::InstructionSequence
### def RubyVM::InstructionSequence.load_from_binary(binary, file, path) -> RubyVM::InstructionSequence

[RubyVM::InstructionSequence#to_binary](../../../method/RubyVM=3a=3aInstructionSequence/i/to_binary.md)により作られたバイナリフォーマットの文字列からiseqのオブジェクトをロードします。

このローダーは検証機構をもっておらず、壊れたり改変されたバイナリを読み込むと深刻な問題を引き起こします。

他者により提供されたバイナリデータはロードすべきではありません。自分が変換したバイナリデータを使うべきです。

`file` と `path` を指定すると、バイナリに埋め込まれているファイルのパスを置き換えてロードします。
どちらも省略した場合は、コンパイル時の値が使われます。
`file` と `path` には同じ絶対パスを指定することを推奨します。

- **param** `binary` -- [RubyVM::InstructionSequence#to_binary](../../../method/RubyVM=3a=3aInstructionSequence/i/to_binary.md) で作られたバイナリフォーマットの文字列を指定します。

- **param** `file` -- `__FILE__` やバックトレースに使われるファイル名を文字列で指定します。

- **param** `path` -- [Kernel?.require_relative](../../../method/Kernel/m/require_relative.md) や [Kernel?.__dir__](../../../method/Kernel/m/__dir__.md) の基準になるパスを文字列で指定します。省略した場合は `file` と同じ値になります。

- **raise** `TypeError` -- `file` や `path` に文字列でないオブジェクト(nil を含む)を指定した場合に発生します。

```ruby title="例"
iseq = RubyVM::InstructionSequence.compile('num = 1 + 2')
binary = iseq.to_binary
p RubyVM::InstructionSequence.load_from_binary(binary).eval # => 3
```


```ruby title="例: ファイルのパスを置き換える"
iseq = RubyVM::InstructionSequence.compile("[__FILE__, __dir__]", "a.rb", "/x/a.rb")
binary = iseq.to_binary

p RubyVM::InstructionSequence.load_from_binary(binary).eval
# => ["a.rb", "/x"]
p RubyVM::InstructionSequence.load_from_binary(binary, "/y/b.rb").eval
# => ["/y/b.rb", "/y"]
p RubyVM::InstructionSequence.load_from_binary(binary, "b.rb", "/z/b.rb").eval
# => ["b.rb", "/z"]
```

- **SEE** [RubyVM::InstructionSequence#to_binary](../../../method/RubyVM=3a=3aInstructionSequence/i/to_binary.md)
