# URI::Generic#port=

### def port=(s)

自身の port を設定します。

Ruby 3.2.10、3.3.10、3.4.7 以降では、設定済みの userinfo は破棄されます。

- **param** `s` -- 自身の port を表す文字列か整数を指定します。

- **raise** `URI::InvalidComponentError` -- 不正な引数 s に対して発生します。

- **raise** `URI::InvalidURIError` -- opaque と port を同時に設定した場合に発生します。
