# Net::HTTP.start

### def Net::HTTP.start(address, port = nil, proxy_addr = :ENV, proxy_port = nil, proxy_user=nil, proxy_pass=nil, opt = {}) -> Net::HTTP
### def Net::HTTP.start(address, port = nil, proxy_addr = :ENV, proxy_port = nil, proxy_user=nil, proxy_pass=nil, opt = {}) {|http| .... } -> object

新しい [Net::HTTP](../../../class/Net=3a=3aHTTP.md) オブジェクトを生成し、
TCP コネクション、 HTTP セッションを開始します。

ブロックを与えた場合には生成したオブジェクトをそのブロックに渡し、ブロックが終わったときに接続を閉じます。このときはブロックの値を返り値とします。

ブロックを与えなかった場合には生成したオブジェクトを渡します。
利用後にはこのオブジェクトを [Net::HTTP#finish](../../../method/Net=3a=3aHTTP/i/finish.md) してください。

proxy_addr に :ENV を指定すると環境変数 http_proxy からプロクシの URI を取り出し利用します。環境変数 http_proxy が定義されていない場合にはプロクシは利用しません。

`opt` を指定しない場合、このメソッドは以下と同じです。

```ruby title="例"
require 'net/http'
Net::HTTP.new(address, port, proxy_addr, proxy_port, proxy_user, proxy_pass).start(&block)
```

最後の引数にハッシュを渡すと `opt` とみなされ、接続を開始する前に、各キーと同じ名前の代入メソッド([Net::HTTP#use_ssl=](../../../method/Net=3a=3aHTTP/i/use_ssl=3d.md)、[Net::HTTP#open_timeout=](../../../method/Net=3a=3aHTTP/i/open_timeout=3d.md)、[Net::HTTP#read_timeout=](../../../method/Net=3a=3aHTTP/i/read_timeout=3d.md) など)を呼びます。対応する代入メソッドがないキーは無視されます。

```ruby title="opt を指定する例"
require 'net/http'
Net::HTTP.start('www.example.org', use_ssl: true, read_timeout: 10) {|http|
  http.get('/')
}
```

- **param** `address` -- 接続するホスト名を文字列で指定します。
- **param** `port` -- 接続するポート番号を指定します。省略した場合は 80、`opt` の `use_ssl` が真の場合は 443 です。
- **param** `proxy_addr` -- プロクシのホスト名もしくはアドレスを文字列で指定します。:ENV を指定すると環境変数 http_proxy を利用してプロクシの設定をします。`nil` を指定すると直接接続します。
- **param** `proxy_port` -- プロクシのポートを指定します。
- **param** `proxy_user` -- プロクシの認証のユーザ名を指定します。省略した場合には認証はなされません。
- **param** `proxy_pass` -- プロクシの認証のパスワードを指定します。
- **param** `opt` -- 接続の設定を [Hash](../../../class/Hash.md) で指定します。`use_ssl` が真の場合、`verify_mode` を指定しなければ [OpenSSL::SSL::VERIFY_PEER](../../../method/OpenSSL=3a=3aSSL/c/VERIFY_PEER.md) を使います。
- **raise** `Net::OpenTimeout` -- 接続がタイムアウトしたときに発生します
- **SEE** [Net::HTTP.new](../../../method/Net=3a=3aHTTP/s/new.md), [Net::HTTP#start](../../../method/Net=3a=3aHTTP/i/start.md)
