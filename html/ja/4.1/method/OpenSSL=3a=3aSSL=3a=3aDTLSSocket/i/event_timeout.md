# OpenSSL::SSL::DTLSSocket#event_timeout

### def event_timeout -> Float | nil

[OpenSSL::SSL::DTLSSocket#handle_events](../../../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/handle_events.md) を呼び出すべきときまでの秒数を返します。

タイマーが動いていない場合は nil を返します。

- **raise** `OpenSSL::SSL::SSLError` -- 取得に失敗した場合に発生します
