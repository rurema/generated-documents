# OpenSSL::X509::CRL#by_serial

### def by_serial(serial) -> OpenSSL::X509::Revoked | nil

serial に一致するシリアル番号を持つ失効証明書を CRL から探し、一致する [OpenSSL::X509::Revoked](../../../class/OpenSSL=3a=3aX509=3a=3aRevoked.md) を返します。

一致するものが無い場合は nil を返します。

[OpenSSL::X509::CRL#revoked](../../../method/OpenSSL=3a=3aX509=3a=3aCRL/i/revoked.md) で全体を配列として取得してから探す場合と異なり、ソート済みのデータに対する検索を行うため、大きな CRL に対しても高速かつ省メモリに動作します。

- **param** `serial` -- 検索する証明書のシリアル番号(整数または [OpenSSL::BN](../../../class/OpenSSL=3a=3aBN.md) オブジェクト)

```text
crl.by_serial(cert.serial)        # => #<OpenSSL::X509::Revoked ...> または nil
crl.by_serial(cert.serial)&.time  # => 失効時刻(失効している場合)
```
