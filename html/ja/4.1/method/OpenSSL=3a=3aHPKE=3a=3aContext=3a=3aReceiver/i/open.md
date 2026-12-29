# OpenSSL::HPKE::Context::Receiver#open

### def open(aad, ciphertext) -> String

[OpenSSL::HPKE::Context::Sender#seal](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aSender/i/seal.md) で暗号化された `ciphertext` を復号して返します。

送信側が複数回暗号化した場合は、暗号化した順に復号する必要があります。

- **param** `aad` -- 送信側が指定したものと同じ追加の認証データ
- **param** `ciphertext` -- 復号するデータ
- **raise** `OpenSSL::HPKE::HPKEError` -- 復号に失敗した場合(`aad` や `info` が送信側と異なる場合、データが改ざんされた場合など)に発生します
