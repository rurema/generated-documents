# OpenSSL::HPKE?.keygen

### module_function def keygen(suite) -> OpenSSL::PKey::PKey

`suite` の KEM に対応する鍵ペアを生成して返します。

- **param** `suite` -- 暗号スイート([OpenSSL::HPKE::Suite](../../../class/OpenSSL=3a=3aHPKE=3a=3aSuite.md) のインスタンス)
- **raise** `OpenSSL::HPKE::HPKEError` -- 鍵の生成に失敗した場合や、`suite` が [OpenSSL::HPKE::Suite](../../../class/OpenSSL=3a=3aHPKE=3a=3aSuite.md) でない場合に発生します
