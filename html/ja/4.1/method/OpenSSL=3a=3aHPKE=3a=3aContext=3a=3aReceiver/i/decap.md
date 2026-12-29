# OpenSSL::HPKE::Context::Receiver#decap

### def decap(enc, priv, info) -> true

[OpenSSL::HPKE::Context::Sender#encap](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aSender/i/encap.md) が返した `enc` から、秘密鍵 `priv` を使って鍵を取り出します。

`info` が送信側と異なる場合でもこのメソッドは成功しますが、後の [OpenSSL::HPKE::Context::Receiver#open](../../../method/OpenSSL=3a=3aHPKE=3a=3aContext=3a=3aReceiver/i/open.md) が失敗します。

1 つのオブジェクトにつき 1 回だけ呼び出せます。

- **param** `enc` -- 送信側がカプセル化した鍵
- **param** `priv` -- 受信側の秘密鍵([OpenSSL::PKey::PKey](../../../class/OpenSSL=3a=3aPKey=3a=3aPKey.md) のインスタンス)
- **param** `info` -- 送信側が指定したものと同じ文字列
- **raise** `OpenSSL::HPKE::HPKEError` -- 鍵の取り出しに失敗した場合に発生します
