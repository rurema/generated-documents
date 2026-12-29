# OpenSSL::SSL::SSLSocket#ssl_shutdown

### def ssl_shutdown -> 0 | 1 | :wait_readable | :wait_writable

OpenSSL の `SSL_shutdown` 関数を 1 回呼び出します。

[OpenSSL::Buffering#close](../../../method/OpenSSL=3a=3aBuffering/i/close.md) や [OpenSSL::SSL::SSLSocket#close_write](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/close_write.md) が内部で使う低水準のメソッドです。
ソケットは閉じず、[OpenSSL::Buffering](../../../class/OpenSSL=3a=3aBuffering.md) の書き込みバッファも書き出しません。

最初の呼び出しでは相手に close_notify アラートを送ります。送信しただけで相手の close_notify をまだ受信していなければ 0 を、受信も済んでいれば 1 を返します。
もう一度呼び出すと相手の close_notify の受信を試み、受信できれば 1 を返します。

このメソッドはブロックしません。ソケットの準備ができていない場合は `:wait_readable` または `:wait_writable` を返します。

ほとんどの場合、このメソッドはアラートの送信にだけ使えば十分です。相手のアラートは、終端に達するまでソケットから読み込めば受け取れます。

- **raise** `OpenSSL::SSL::SSLError` -- ハンドシェイクを開始する前に呼び出した場合や、回復できないエラーが起きた場合に発生します
- **raise** `SystemCallError` -- ソケットへの入出力でエラーが起きた場合に発生します
