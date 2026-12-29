# OpenSSL::PKey::PKey#decapsulate

### def decapsulate(ciphertext) -> String

`self` の秘密鍵の部分を使って、鍵デカプセル化 (key decapsulation) を行います。[OpenSSL::PKey::PKey#encapsulate](../../../method/OpenSSL=3a=3aPKey=3a=3aPKey/i/encapsulate.md) が返した暗号化されたデータから、共有される秘密鍵を復元します。

- **param** `ciphertext` -- [OpenSSL::PKey::PKey#encapsulate](../../../method/OpenSSL=3a=3aPKey=3a=3aPKey/i/encapsulate.md) が返した暗号化されたデータ
- **return** -- 復元された共有の秘密鍵の文字列
- **raise** `OpenSSL::PKey::PKeyError` -- デカプセル化に失敗した場合に発生します
- **SEE** [OpenSSL::PKey::PKey#encapsulate](../../../method/OpenSSL=3a=3aPKey=3a=3aPKey/i/encapsulate.md)
