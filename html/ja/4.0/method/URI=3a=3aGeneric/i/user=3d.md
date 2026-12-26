# URI::Generic#user=

### def user=(s)

自身の user を設定します。

Ruby 3.2.10、3.3.10、3.4.7 以降では、設定済みの password は破棄されます。

- **param** `s` -- 自身の user を表す文字列を指定します。

- **raise** `URI::InvalidComponentError` -- 不正な引数 s に対して発生します。

- **raise** `URI::InvalidURIError` -- opaque と user を同時に設定した場合に発生します。
