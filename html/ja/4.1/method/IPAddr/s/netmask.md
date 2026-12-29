# IPAddr.netmask

### def IPAddr.netmask(prefix, family = Socket::AF_UNSPEC) -> String

指定したプリフィックス長とアドレスファミリに対応するサブネットマスクを、文字列表現で返します。

IPv4 では `"255.255.255.0"` のようにドット区切りの 10 進数で、IPv6 では `"ffff:ffff:ffff:ffff:0000:0000:0000:0000"` のように省略しない 16 進数で返します。
`family` の既定値は `Socket::AF_UNSPEC` ですが、このメソッドでは `Socket::AF_INET` か `Socket::AF_INET6` を必ず指定する必要があります。

- **param** `prefix` -- プリフィックス長。IPv4 では 0 から 32、IPv6 では 0 から 128 までの整数を指定します。
- **param** `family` -- アドレスファミリ。[Socket::Constants::AF_INET](../../../method/Socket=3a=3aConstants/c/AF_INET.md) か [Socket::Constants::AF_INET6](../../../method/Socket=3a=3aConstants/c/AF_INET6.md) を指定します。

- **raise** `IPAddr::InvalidPrefixError` -- `prefix` が整数でない場合や、範囲外の場合に発生します。
- **raise** `IPAddr::AddressFamilyError` -- `family` が `Socket::AF_INET` でも `Socket::AF_INET6` でもない場合(省略した場合を含む)に発生します。

```ruby title="例"
require "ipaddr"
p IPAddr.netmask(24, Socket::AF_INET)  # => "255.255.255.0"
p IPAddr.netmask(64, Socket::AF_INET6) # => "ffff:ffff:ffff:ffff:0000:0000:0000:0000"
```

- **SEE** [IPAddr#netmask](../../../method/IPAddr/i/netmask.md)
