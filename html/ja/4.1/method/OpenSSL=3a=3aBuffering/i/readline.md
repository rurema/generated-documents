# OpenSSL::Buffering#readline

### def readline(eol = $/, limit = nil, chomp: false) -> String

通信路から一行読み込んで、それを返します。

行区切りは eol で指定した文字列/正規表現になります。

読み込みが終端に到達した場合は例外 EOFError を発生します。

[IO#readline](../../../method/IO/i/readline.md) と同様に、`eol` に nil を渡すと残りすべてを 1 行として読み込み、`""` を渡すと空行を区切りとして(パラグラフモード)読み込みます。
`eol` を省略して `limit` だけを渡すこともできます。

- **param** `eol` -- 行区切り文字列/正規表現
- **param** `limit` -- 最大の読み込みバイト数
- **param** `chomp` -- 真を指定すると読み込んだ行の末尾の行区切り文字列を取り除きます
- **raise** `EOFError` -- 読み込みが終端に到達した場合に発生します。
