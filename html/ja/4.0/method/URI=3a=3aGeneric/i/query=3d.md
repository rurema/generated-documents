# URI::Generic#query=

### def query=(s)

自身の query を設定します。

- **param** `s` -- 自身の query を表す文字列を指定します。

- **raise** `URI::InvalidURIError` -- opaque と query を同時に設定した場合に発生します。また、`s` に `%zz` のように `%` の直後の 2 文字がどちらも 16 進数字でない並びが含まれる場合に発生します。
