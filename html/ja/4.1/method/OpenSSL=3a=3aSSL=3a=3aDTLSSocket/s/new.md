# OpenSSL::SSL::DTLSSocket.new

### def OpenSSL::SSL::DTLSSocket.new(io, context = OpenSSL::SSL::SSLContext.dtls, sync_close: nil) -> OpenSSL::SSL::DTLSSocket

`io` をラップして DTLSSocket オブジェクトを生成します。

- **param** `io` -- 相手に接続済みのソケット
- **param** `context` -- [OpenSSL::SSL::SSLContext.dtls](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/s/dtls.md) で生成したコンテキスト
- **param** `sync_close` -- 真を指定すると、DTLSSocket を閉じるときに `io` も閉じます
