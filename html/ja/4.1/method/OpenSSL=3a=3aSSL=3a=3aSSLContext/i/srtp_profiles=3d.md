# OpenSSL::SSL::SSLContext#srtp_profiles=

### def srtp_profiles=(profiles)

DTLS の `use_srtp` 拡張([RFC:5764])で使う SRTP プロテクションプロファイルのリストを設定します。

このリストは DTLS の接続でのみ使われます。ハンドシェイクで選ばれたプロファイルは [OpenSSL::SSL::DTLSSocket#srtp_profile](../../../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/srtp_profile.md) で取得できます。

```ruby title="例"
require 'openssl'
ctx = OpenSSL::SSL::SSLContext.dtls
ctx.srtp_profiles = "SRTP_AEAD_AES_128_GCM:SRTP_AES128_CM_SHA1_80"
```

- **param** `profiles` -- コロン区切りのプロファイル名の文字列
- **raise** `OpenSSL::SSL::SSLError` -- 設定に失敗した場合(未知のプロファイル名を指定した場合など)に発生します
