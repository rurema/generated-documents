# OpenSSL::SSL::SSLContext.dtls

### def OpenSSL::SSL::SSLContext.dtls -> OpenSSL::SSL::SSLContext

DTLS 用の SSL コンテキストオブジェクトを生成します。

生成したコンテキストは [OpenSSL::SSL::DTLSSocket](../../../class/OpenSSL=3a=3aSSL=3a=3aDTLSSocket.md) で使います。
[OpenSSL::SSL::SSLContext#min_version=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/min_version=3d.md) や [OpenSSL::SSL::SSLContext#max_version=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/max_version=3d.md) には、`:DTLS1_2` のような DTLS のバージョンを指定します。

OpenSSL 3.2 以降で DTLS が有効な場合にのみ利用できます。

- **SEE** [OpenSSL::SSL::DTLSSocket.new](../../../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/s/new.md)
