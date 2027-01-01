# Net::HTTP.new

### def Net::HTTP.new(address, port = 80, proxy_addr = :ENV, proxy_port = nil, proxy_user=nil, proxy_pass=nil, no_proxy=nil, proxy_use_ssl=nil) -> Net::HTTP

新しい [Net::HTTP](../../../class/Net=3a=3aHTTP.md) オブジェクトを生成します。

proxy_addr に :ENV を指定すると自動的に環境変数 http_proxy からプロクシの URI を取り出し利用します。この場合環境変数 http_proxy が定義されていない場合にはプロクシは利用せず直接接続します。
詳しくは [URI::Generic#find_proxy](../../../method/URI=3a=3aGeneric/i/find_proxy.md) を参照してください。

明示的にプロクシのホスト名とポート番号を指定してプロクシを利用することもできます。
このときには proxy_addr にホスト名もしくは IP アドレスを渡します。
このときに proxy_userを指定するとプロクシの認証が行われます。
no_proxy の文字列に address のホスト名やIPアドレスが含まれている場合はプロクシを利用せず直接接続します。

このメソッドは TCP コネクションを張りません。

- **param** `address` -- 接続するホスト名を文字列で指定します。
- **param** `port` -- 接続するポート番号を指定します。
- **param** `proxy_addr` -- プロクシのホスト名もしくはアドレスを文字列で指定します。:ENV を指定すると環境変数 http_proxy を利用してプロクシの設定をします。`nil` を指定すると直接接続します。
- **param** `proxy_port` -- プロクシのポートを指定します。
- **param** `proxy_user` -- プロクシの認証のユーザ名を指定します。省略した場合には認証はなされません。
- **param** `proxy_pass` -- プロクシの認証のパスワードを指定します。
- **param** `no_proxy` -- プロクシを経由せずに接続するホストの名前/IPアドレスを文字列で指定します。
- **param** `proxy_use_ssl` -- プロクシとの接続に SSL/TLS を使うかどうかを指定します。接続先に SSL/TLS を使う場合([Net::HTTP#use_ssl=](../../../method/Net=3a=3aHTTP/i/use_ssl=3d.md))にだけ効きます。`proxy_addr` に `:ENV` を指定した場合は無視されます。[Net::HTTP#proxy_use_ssl=](../../../method/Net=3a=3aHTTP/i/proxy_use_ssl=3d.md) も参照してください。
