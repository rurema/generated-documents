# OpenSSL::HPKE::Context::Receiver.new

### def OpenSSL::HPKE::Context::Receiver.new(suite) -> OpenSSL::HPKE::Context::Receiver

暗号スイート `suite` を使う受信側のコンテキストを生成します。

- **param** `suite` -- 暗号スイート([OpenSSL::HPKE::Suite](../../../class/OpenSSL=3a=3aHPKE=3a=3aSuite.md) のインスタンス)
- **raise** `OpenSSL::HPKE::HPKEError` -- 生成に失敗した場合や、`suite` が [OpenSSL::HPKE::Suite](../../../class/OpenSSL=3a=3aHPKE=3a=3aSuite.md) でない場合に発生します
