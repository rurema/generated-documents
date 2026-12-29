# OpenSSL::HPKE::Context#export

### def export(length, label) -> String

共有している鍵から、`label` に対応する `length` バイトの秘密の値を導出して返します。

送信側は [OpenSSL::HPKE::Context::Sender#encap](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aSender/i/encap.md)、受信側は [OpenSSL::HPKE::Context::Receiver#decap](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aReceiver/i/decap.md) で鍵を共有した後に呼び出してください。
両者が同じ `length` と `label` を指定すると、同じ値が得られます。

```ruby title="例"
require 'openssl'
suite = OpenSSL::HPKE::Suite.new("x25519", "hkdf-sha256", "aes-128-gcm")
key = OpenSSL::HPKE.keygen(suite)
sender = OpenSSL::HPKE::Context::Sender.new(suite)
enc = sender.encap(key.raw_public_key, "info")
receiver = OpenSSL::HPKE::Context::Receiver.new(suite)
receiver.decap(enc, key, "info")
p sender.export(32, "label") == receiver.export(32, "label") # => true
```

- **param** `length` -- 導出する値のバイト数
- **param** `label` -- 導出する値を区別するための文字列
- **raise** `OpenSSL::HPKE::HPKEError` -- 導出に失敗した場合(鍵を共有する前に呼び出した場合など)に発生します
