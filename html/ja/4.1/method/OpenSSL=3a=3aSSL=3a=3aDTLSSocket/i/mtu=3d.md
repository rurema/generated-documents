# OpenSSL::SSL::DTLSSocket#mtu=

### def mtu=(mtu)

接続の MTU を設定します。

ハンドシェイクのメッセージは、この値以下の大きさ(IP ヘッダと UDP ヘッダを除いたバイト数)のデータグラムで送られます。
[OpenSSL::SSL::SSLContext#options=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/options=3d.md) に `OpenSSL::SSL::OP_NO_QUERY_MTU` も指定する必要があります。指定しないと、ハンドシェイクの開始時に OpenSSL がこの値を破棄します。

- **param** `mtu` -- MTU のバイト数
- **raise** `OpenSSL::SSL::SSLError` -- 設定に失敗した場合に発生します
