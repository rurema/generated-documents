# OpenSSL::Buffering#each_byte

### def each_byte{|ch| ... } -> ()
### def each_byte -> Enumerator

現在の読み込み位置から 1 バイトずつ読み込み、それを文字列としてブロックの引数として呼び出します。

ブロックを省略した場合は [Enumerator](../../../class/Enumerator.md) を返します。

[IO#each_byte](../../../method/IO/i/each_byte.md) と同様です。
