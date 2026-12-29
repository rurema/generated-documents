# OpenSSL::SSL::SSLSocket#group

### def group -> String | nil

現在の TLS セッションを確立する際の鍵共有に使われたグループの名前を返します。

例えば `"x25519"` のような文字列を返します。

OpenSSL 3.2 以降が必要です。

- **SEE** [OpenSSL::SSL::SSLContext#groups=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/groups=3d.md)
