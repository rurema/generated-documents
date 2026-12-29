# OpenSSL::SSL::SSLSocket#peer_sigalg

### def peer_sigalg -> String | nil

TLS ハンドシェイクで接続相手が署名に使った署名アルゴリズムの名前を返します。

`"rsa_pss_rsae_sha256"` のような、IANA に登録されている署名スキームの名前を返します。
接続相手が署名していない場合(クライアント証明書を使わないクライアントと接続したサーバなど)は nil を返します。

OpenSSL 3.5 以降が必要です。

- **SEE** [OpenSSL::SSL::SSLSocket#sigalg](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/sigalg.md), [OpenSSL::SSL::SSLContext#sigalgs=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/sigalgs=3d.md)
