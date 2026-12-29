# OpenSSL::PKey::PKey#encapsulate

### def encapsulate -> [String, String]

`self` の公開鍵の部分を使って、鍵カプセル化 (key encapsulation) を行います。

- **return** -- `[暗号化されたデータ, 共有される秘密鍵]` という 2 要素の配列
- **raise** `OpenSSL::PKey::PKeyError` -- カプセル化に失敗した場合に発生します
- **SEE** [OpenSSL::PKey::PKey#decapsulate](../../../method/OpenSSL=3a=3aPKey=3a=3aPKey/i/decapsulate.md)
