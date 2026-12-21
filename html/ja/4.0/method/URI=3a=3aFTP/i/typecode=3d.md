# URI::FTP#typecode=

### def typecode=(t)

ファイル転送のタイプを文字列で指定します。

- **param** `t` -- ファイル転送のタイプを文字列で指定します。"a" はテキスト、"i" はバイナリ、"d" はディレクトリを表します。

- **raise** `URI::InvalidComponentError` -- 不正な引数 `t` に対して発生します。
