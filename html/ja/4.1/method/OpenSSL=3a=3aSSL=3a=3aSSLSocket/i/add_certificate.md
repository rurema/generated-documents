# OpenSSL::SSL::SSLSocket#add_certificate

### def add_certificate(certificate, pkey, extra_certs = nil) -> self

この接続で使う証明書とその秘密鍵を追加します。

[OpenSSL::SSL::SSLContext#add_certificate](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/add_certificate.md) と違い、この接続にだけ適用されます。引数の意味は同じです。
ハンドシェイクを行う前に呼び出してください。

- **param** `certificate` -- 追加する証明書([OpenSSL::X509::Certificate](../../../class/OpenSSL=3a=3aX509=3a=3aCertificate.md) のインスタンス)
- **param** `pkey` -- `certificate` に対応する秘密鍵([OpenSSL::PKey::PKey](../../../class/OpenSSL=3a=3aPKey=3a=3aPKey.md) のインスタンス)
- **param** `extra_certs` -- `certificate` に続けて送信する証明書チェイン([OpenSSL::X509::Certificate](../../../class/OpenSSL=3a=3aX509=3a=3aCertificate.md) の配列)
- **raise** `ArgumentError` -- `certificate` が公開鍵を含んでいない場合や、`pkey` が `certificate` の公開鍵と一致しない場合に発生します
- **raise** `OpenSSL::SSL::SSLError` -- 証明書や秘密鍵の設定に失敗した場合に発生します
