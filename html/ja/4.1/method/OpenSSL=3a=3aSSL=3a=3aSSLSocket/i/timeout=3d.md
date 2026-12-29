# OpenSSL::SSL::SSLSocket#timeout=

### def timeout -> Numeric | nil
{: since="3.4.0"}
### def timeout=(numeric)
{: since="3.4.0"}

ラップされているソケットに設定されている入出力のタイムアウトを秒単位で取得・設定します。

[IO#timeout](../../../method/IO/i/timeout.md), [IO#timeout=](../../../method/IO/i/timeout=3d.md) と同様です。

- **param** `numeric` -- タイムアウトの秒数。nil を指定するとタイムアウトを解除します
