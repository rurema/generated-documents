# OpenSSL::SSL::SSLSocket#accept

### def accept(timeout: self.timeout) -> self

TLS/SSL 通信をサーバモードとして開始し、クライアントからのハンドシェイク開始を待ち、クライアントとのハンドシェイクを実行します。

`timeout` 秒以内にハンドシェイクが完了しない場合は例外 [IO::TimeoutError](../../../class/IO=3a=3aTimeoutError.md) が発生します。
`timeout` を省略した場合はラップされているソケットのタイムアウト
([OpenSSL::SSL::SSLSocket#timeout](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/timeout.md))を使います。

- **param** `timeout` -- ハンドシェイクのタイムアウトの秒数。nil を指定するとタイムアウトしません
- **raise** `OpenSSL::SSL::SSLError` -- ハンドシェイクに失敗した(VERIFY_PEER で証明書の検証に失敗した場合や、プロトコル合意に失敗したなど)
       場合に発生します
- **raise** `IO::TimeoutError` -- `timeout` 秒以内にハンドシェイクが完了しなかった場合に発生します
- **SEE** [OpenSSL::SSL::SSLSocket#connect](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/connect.md),
     [OpenSSL::SSL::SSLSocket#accept_nonblock](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/accept_nonblock.md)
