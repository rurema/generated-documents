# Resolv::DNS.new

### def Resolv::DNS.new(resolv_conf = nil) -> Resolv::DNS

新しい DNS リゾルバを生成します。

resolv_conf が nil の場合は
/etc/resolv.conf もしくはプラットフォーム固有の
DNS設定を利用します。
Cygwin 以外の Windows では、/etc/resolv.conf が存在してもレジストリの DNS 設定を利用します(Ruby 4.0 までは、カレントドライブ上の /etc/resolv.conf が存在すればそれを利用していました)。
resolv_conf が文字列の場合は /etc/resolv.conf と同じフォーマットのファイルを設定に利用します。
resolv_conf がハッシュの場合は、:nameserver, :search, :ndots
というキーが利用可能です。
それぞれの意味は [man:resolv.conf(5)] を参照してください。
また、:nameserver_portでアドレスとポートを指定できます。

```ruby
require "resolv"
Resolv::DNS.new(:nameserver => ['210.251.121.21'],
                :search => ['ruby-lang.org'],
                :ndots => 1)

Resolv::DNS.new(:nameserver_port => [['8.8.8.8', 53], ['8.8.4.4', 53]],
                :search => ['ruby-lang.org'],
                :ndots => 1)
```

- **param** `resolv_conf` -- DNSの設定を与えます。
