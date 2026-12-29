names=merge_options
visibility=public
kind=defined
source_location=manual/api/rubygems/command.md
since_by_name=merge_options=1.9.3
until_by_name=merge_options=4.1
rbs_sig=(uninitialized)

### def merge_options(new_options) -> Hash

与えられたオプションとデフォルトのオプションをマージします。
しかし、新しいオプションに同一のキーがあってもデフォルトのオプションは変更されません。

- **param** `new_options` -- 新しいコマンドオプションをハッシュで指定します。

