# OpenSSL::HPKE::Suite.new

### def OpenSSL::HPKE::Suite.new(kem, kdf, aead) -> OpenSSL::HPKE::Suite

KEM、KDF、AEAD を指定して暗号スイートを生成します。

3 つの引数は、アルゴリズム名の文字列か、IANA に登録されたアルゴリズム ID の整数で指定します。
文字列には次のような名前を指定できます。

  - KEM: `"P-256"`, `"P-384"`, `"P-521"`, `"x25519"`, `"x448"`
  - KDF: `"hkdf-sha256"`, `"hkdf-sha384"`, `"hkdf-sha512"`
  - AEAD: `"aes-128-gcm"`, `"aes-256-gcm"`, `"chacha20-poly1305"`, `"exporter"`

AEAD に `"exporter"` を指定したスイートは、[OpenSSL::HPKE::Context#export](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext/i/export.md) 専用で、メッセージの暗号化と復号はできません。

```ruby title="例"
require 'openssl'
suite = OpenSSL::HPKE::Suite.new("x25519", "hkdf-sha256", "aes-128-gcm")
p suite.kem_id  # => 32
p suite.kdf_id  # => 1
p suite.aead_id # => 1
suite2 = OpenSSL::HPKE::Suite.new(32, 1, 1)
p suite2.kem_id # => 32
```

- **param** `kem` -- KEM の名前か ID
- **param** `kdf` -- KDF の名前か ID
- **param** `aead` -- AEAD の名前か ID
- **raise** `OpenSSL::HPKE::HPKEError` -- 対応していない組み合わせを指定した場合に発生します
