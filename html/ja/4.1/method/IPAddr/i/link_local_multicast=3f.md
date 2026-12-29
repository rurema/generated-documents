# IPAddr#link_local_multicast?

### def link_local_multicast? -> bool

`self` がリンクローカルマルチキャストアドレスなら真を返します。IPv4 の 224.0.0.0/24(Local Network Control Block)と IPv6 の ff02::/16 がリンクローカルマルチキャストとみなされます。IPv4 射影 IPv6 アドレス範囲内のリンクローカルマルチキャストな IPv4 アドレスもリンクローカルマルチキャストとみなされます。

- **SEE** [IPAddr#multicast?](../../../method/IPAddr/i/multicast=3f.md)
