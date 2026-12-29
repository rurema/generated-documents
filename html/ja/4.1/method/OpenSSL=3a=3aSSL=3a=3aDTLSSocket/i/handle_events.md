# OpenSSL::SSL::DTLSSocket#handle_events

### def handle_events -> nil

OpenSSL の `SSL_handle_events` 関数を 1 回呼び出します。

[OpenSSL::SSL::DTLSSocket#event_timeout](../../../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/event_timeout.md) の時間が経過していれば、相手から応答のないメッセージを再送します。
このメソッドはブロックしません。

- **raise** `OpenSSL::SSL::SSLError` -- 失敗した場合(何度再送しても相手が応答しない場合など)に発生します
