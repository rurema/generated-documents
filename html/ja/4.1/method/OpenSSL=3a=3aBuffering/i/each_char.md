# OpenSSL::Buffering#each_char

### def each_char{|c| ... } -> self
### def each_char -> Enumerator

現在の読み込み位置から [OpenSSL::Buffering#getc](../../../method/OpenSSL=3a=3aBuffering/i/getc.md) で 1 文字ずつ読み込み、それを引数としてブロックを呼び出します。

ブロックを省略した場合は [Enumerator](../../../class/Enumerator.md) を返します。

[IO#each_char](../../../method/IO/i/each_char.md) と同様です。
