# IO::Buffer#read

### def read(io, offset = 0, length = nil) -> Integer

io から読み込んだ内容をバッファに書き込みます。

io から最大 length バイトを 1 回の操作で読み込み、バッファの offset の位置から書き込みます。
短い読み込みも正常な結果で、読み込めたバイト数がそのまま返ります。

読み込みは io の現在の位置から行われ、io の位置は読み込んだ分だけ進みます。

- **param** `io` -- 読み込み元の [IO](../../../class/IO.md) を指定します。

- **param** `offset` -- 読み込んだ内容を書き込む位置を、バッファの先頭からの
             バイト数で指定します。省略した場合は 0 です。

- **param** `length` -- 読み込む最大のバイト数を整数で指定します。
             省略するか nil を指定した場合は、バッファの大きさから offset を
             引いた値、つまりバッファの残り全体になります。
             0 を指定した場合は何もしません。

- **return** -- 読み込んだバイト数を返します。読み込みに失敗した場合は
             errno を負にした整数を返します。例外は発生しません。

- **raise** `ArgumentError` -- offset と length の合計がバッファの大きさを超える場合に発生します。


```ruby
File.write("test.txt", "Hello World")

buf = IO::Buffer.new(11)
File.open("test.txt") do |io|
  p buf.read(io, 0, 11) # => 11
end
p buf.get_string        # => "Hello World"
```

```ruby title="例: 読み込みに失敗した場合は -errno を返す"
File.write("test.txt", "Hello World")

buf = IO::Buffer.new(4)
# 書き込み専用で開いたファイルからは読み込めない
File.open("test.txt", "w") do |io|
  p buf.read(io, 0, 4)   # => -9
end
p(-Errno::EBADF::Errno)  # => -9
```


- **SEE** [IO::Buffer#pread](../../../method/IO=3a=3aBuffer/i/pread.md), [IO::Buffer#write](../../../method/IO=3a=3aBuffer/i/write.md)
