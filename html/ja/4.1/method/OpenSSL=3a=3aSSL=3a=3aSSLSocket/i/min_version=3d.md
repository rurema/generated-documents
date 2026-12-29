# OpenSSL::SSL::SSLSocket#min_version=

### def min_version=(version)

この接続で使う SSL/TLS プロトコルバージョンの下限を設定します。

[OpenSSL::SSL::SSLContext#min_version=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/min_version=3d.md) と違い、この接続にだけ適用されます。指定できる値は同じです。
ハンドシェイクを行う前に呼び出してください。

- **param** `version` -- 設定するプロトコルバージョンの下限(整数の定数、シンボル、もしくは nil)
- **raise** `OpenSSL::SSL::SSLError` -- バージョンの設定に失敗した場合に発生します
- **raise** `ArgumentError` -- `version` が認識できない値の場合に発生します
- **SEE** [OpenSSL::SSL::SSLSocket#max_version=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/max_version=3d.md)
