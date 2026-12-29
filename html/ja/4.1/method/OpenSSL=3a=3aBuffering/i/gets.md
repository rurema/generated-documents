# OpenSSL::Buffering#gets

### def gets(eol=$/, limit=nil, chomp: false) -> String | nil

通信路から一行読み込んで、それを返します。

行区切りは eol で指定した文字列/正規表現になります。

最大 limit バイトの文字列を返します。1 行がそれより長い場合はそこで切られます。limit が nil の場合は
eol に到達するまで読み込みます。

読み込みが終端に到達した場合は nil を返します。

[IO#gets](../../../method/IO/i/gets.md) と同様に、`eol` に nil を渡すと残りすべてを 1 行として読み込み、`""` を渡すと空行を区切りとして(パラグラフモード)読み込みます。
`eol` を省略して `limit` だけを渡すこともできます。

- **param** `eol` -- 行区切り文字列/正規表現
- **param** `limit` -- 最大の読み込みバイト数
- **param** `chomp` -- 真を指定すると読み込んだ行の末尾の行区切り文字列を取り除きます
- **raise** `ArgumentError` -- `eol` に正規表現を指定し、`chomp` に真を指定した場合に発生します。
