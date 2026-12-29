# OpenSSL::HPKE::Context::Sender#seal

### def seal(aad, plaintext) -> String

`plaintext` を AEAD で暗号化して返します。

`aad` は暗号化されませんが、改ざんを検出する対象になります。
[OpenSSL::HPKE::Context::Receiver#open](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aReceiver/i/open.md) では同じ `aad` を指定する必要があります。
繰り返し呼び出すことができ、受信側は暗号化した順に復号します。

- **param** `aad` -- 追加の認証データ
- **param** `plaintext` -- 暗号化する文字列
- **raise** `OpenSSL::HPKE::HPKEError` -- 暗号化に失敗した場合([OpenSSL::HPKE::Context::Sender#encap](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aSender/i/encap.md) より前に呼び出した場合など)に発生します
