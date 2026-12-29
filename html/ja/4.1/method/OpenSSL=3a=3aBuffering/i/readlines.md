# OpenSSL::Buffering#readlines

### def readlines(eol = $/, limit = nil, chomp: false) -> [String]

データを通信路から末端まで全て読み込んで、各行を要素として持つ配列を返します。

行区切りは eol で指定した文字列/正規表現になります。

[IO#readlines](../../../method/IO/i/readlines.md) と同様に、`eol` に nil を渡すと残りすべてを 1 つの要素とし、`""` を渡すと空行を区切りとして(パラグラフモード)各行に分けます。
`eol` を省略して `limit` だけを渡すこともできます。

- **param** `eol` -- 行区切り文字列/正規表現
- **param** `limit` -- 1 行の最大の読み込みバイト数
- **param** `chomp` -- 真を指定すると各行の末尾の行区切り文字列を取り除きます
