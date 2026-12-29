# Net::HTTP#request_query

### def request_query(path, data, initheader = nil) -> Net::HTTPResponse
### def request_query(path, data, initheader = nil) {|response| .... } -> Net::HTTPResponse

サーバ上の path にあるエンティティに対し文字列 data を QUERY メソッドで送ります。

返り値は [Net::HTTPResponse](../../../class/Net=3a=3aHTTPResponse.md) のインスタンスです。

ブロックとともに呼び出されたときは、エンティティボディをソケットから読み出す前に、接続を維持した状態で [Net::HTTPResponse](../../../class/Net=3a=3aHTTPResponse.md) オブジェクトをブロックに渡します。

- **param** `path` -- リクエストを送るパスを文字列で指定します。
- **param** `data` -- 送るデータを文字列で指定します。
- **param** `initheader` -- リクエストの HTTP ヘッダをハッシュで指定します。

- **SEE** [Net::HTTP#query](../../../method/Net=3a=3aHTTP/i/query.md), [Net::HTTPResponse#read_body](../../../method/Net=3a=3aHTTPResponse/i/read_body.md), [Net::HTTP::Query](../../../class/Net=3a=3aHTTP=3a=3aQuery.md)
