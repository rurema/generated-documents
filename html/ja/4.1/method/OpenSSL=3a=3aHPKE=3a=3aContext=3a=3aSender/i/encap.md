# OpenSSL::HPKE::Context::Sender#encap

### def encap(pub, info) -> String

受信側の公開鍵 `pub` に向けて鍵をカプセル化し、カプセル化した鍵を返します。

返り値は受信側に渡して、[OpenSSL::HPKE::Context::Receiver#decap](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aReceiver/i/decap.md) に指定します。
`pub` には [OpenSSL::PKey::PKey](../../../class/OpenSSL=3a=3aPKey=3a=3aPKey.md) のオブジェクトではなく、公開鍵のバイト列を指定します。
X25519 や X448 の場合は [OpenSSL::PKey::PKey#raw_public_key](../../../method/OpenSSL=3a=3aPKey=3a=3aPKey/i/raw_public_key.md)、P-256 などの楕円曲線の場合は鍵の `public_key.to_octet_string(:uncompressed)` で得られます。

1 つのオブジェクトにつき 1 回だけ呼び出せます。

- **param** `pub` -- 受信側の公開鍵のバイト列
- **param** `info` -- 鍵の用途を区別するための文字列。受信側も同じ値を指定する必要があります
- **raise** `OpenSSL::HPKE::HPKEError` -- カプセル化に失敗した場合に発生します
