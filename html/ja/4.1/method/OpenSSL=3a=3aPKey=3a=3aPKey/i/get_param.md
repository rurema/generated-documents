# OpenSSL::PKey::PKey#get_param

### def get_param(key) -> String | OpenSSL::BN

鍵からパラメータを取得します。OpenSSL 3.0 以降で利用できる `EVP_PKEY_get_params()` 関数への低レベルなインターフェースです。

対応するパラメータ名や返り値の型については、対応する `EVP_PKEY-*` のマニュアルページや、利用している OpenSSL プロバイダのドキュメントを確認してください。

- **param** `key` -- 取得したいパラメータの名前を表す文字列
- **return** -- 取得したパラメータの値です。パラメータやアルゴリズムによって型が異なります
- **raise** `OpenSSL::PKey::PKeyError` -- key が認識できないパラメータ名である場合や、取得に失敗した場合に発生します
