# class Net::ReadLimitExceeded < Net::ProtocolError

データを読み出すときに、区切りが見つかるまでのサイズが上限を超えた場合に発生する例外です。

[net/http](../library/net=2fhttp.md) はレスポンスのステータス行やヘッダなどを 1 行ずつ読み込むときに 1 MiB の上限を設定しています。超えた場合は、この例外を原因 ([Exception#cause](../method/Exception/i/cause.md)) とする [Net::HTTPBadResponse](../class/Net=3a=3aHTTPBadResponse.md) が発生します。
