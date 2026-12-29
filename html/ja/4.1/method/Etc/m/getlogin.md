# Etc?.getlogin

### module_function def getlogin -> String | nil

自分の login 名を返します。得られなかった場合は nil を返します。

getlogin は [man:su(1)] などでログイン時のユーザとは異なるユーザになっている場合、現在ではなくログイン時のユーザを返します。

Windows では、プロセスの開始時に決まったログイン名(環境変数 `USER`、無ければ `USERNAME`、どちらも無ければ `GetUserName()` の結果)を返します。Ruby 4.0 までは、プロセスの開始後に `ENV['USER']` を変更すると、変更後の値を返していました。

このメソッドが失敗した場合は [Etc?.getpwuid](../../../method/Etc/m/getpwuid.md) にフォールバックするとよいでしょう。

たとえば、環境変数 USER などもあわせて、以下のようにフォールバックできます。

```ruby
require "etc"
login_user = ENV['USER'] || ENV['LOGNAME'] || Etc.getlogin || Etc.getpwuid.name
```
