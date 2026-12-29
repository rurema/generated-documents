# IPAddr#multicast?

### def multicast? -> bool

`self` がマルチキャストアドレスなら真を返します。IPv4 の 224.0.0.0/4 と IPv6 の ff00::/8 がマルチキャストとみなされます。IPv4 射影 IPv6 アドレス範囲内のマルチキャストな IPv4 アドレスもマルチキャストとみなされます。

- **SEE** [IPAddr#link_local_multicast?](../../../method/IPAddr/i/link_local_multicast=3f.md)
