# OpenSSL::Digest#squeeze

### def squeeze(length) -> String

SHAKE128 や SHAKE256 などの拡張可能出力関数(XOF)の出力を `length` バイト返します。

繰り返し呼び出すと、前回の続きの出力が得られます。

このメソッドはオブジェクトの内部状態を変更します。呼び出した後は [OpenSSL::Digest#update](../../../method/OpenSSL=3a=3aDigest/i/update.md) や `<<` でデータを追加しないでください。例外が発生しない場合でも、以降の出力は正しい値になりません。
状態を変えずに出力を得たい場合は、[Object#dup](../../../method/Object/i/dup.md) でコピーしたオブジェクトに対して呼び出してください。[OpenSSL::Digest#reset](../../../method/OpenSSL=3a=3aDigest/i/reset.md) すると最初からやり直せます。

OpenSSL 3.3 以降が必要です。

```ruby title="例"
require 'openssl'
digest = OpenSSL::Digest.new("SHAKE128")
digest << "abc"
p digest.squeeze(8).unpack1("H*") # => "5881092dd818bf5c"
p digest.squeeze(8).unpack1("H*") # => "f8a3ddb793fbcba7"
```

- **param** `length` -- 出力するバイト数
- **raise** `ArgumentError` -- `length` が負の場合に発生します
- **raise** `OpenSSL::Digest::DigestError` -- XOF でないハッシュ関数に対して呼び出した場合などに発生します
- **raise** `NotImplementedError` -- OpenSSL が対応していない場合に発生します
