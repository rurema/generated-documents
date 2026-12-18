# Addrinfo.foreach

### def Addrinfo.foreach(nodename, service, family=nil, socktype=nil, protocol=nil, flags=0, timeout: nil) -> Enumerator
### def Addrinfo.foreach(nodename, service, family=nil, socktype=nil, protocol=nil, flags=0, timeout: nil){|addrinfo| ... } -> [Addrinfo]

[Addrinfo.getaddrinfo](../../../method/Addrinfo/s/getaddrinfo.md) で得られる配列の各要素を繰り返します。

ブロックを省略した場合は [Enumerator](../../../class/Enumerator.md) を返します。

- **param** `nodename` -- ノード名文字列(ホスト名もしくは IP アドレス)
- **param** `service` -- サービス名(文字列もしくはポート番号の整数)
- **param** `family` -- プロトコルファミリー(整数、文字列、シンボル、もしくは nil)
- **param** `socktype` -- ソケットタイプ(整数、文字列、シンボル、もしくは nil)
- **param** `protocol` -- プロトコル(整数、もしくは nil)
- **param** `flags` -- フラグ(整数)
- **param** `timeout` -- 名前解決のタイムアウトを秒数で指定します。`nil` の場合はタイムアウトしません。`nodename` が IP アドレスの場合など、名前解決のための問い合わせをしない場合は無視されます。mswin と mingw ではタイムアウトしません。

- **raise** `IO::TimeoutError` -- 名前解決が `timeout` で指定した時間内に終わらなかった場合に発生します。
- **raise** `ArgumentError` -- `timeout` に負の数を指定した場合に発生します。
