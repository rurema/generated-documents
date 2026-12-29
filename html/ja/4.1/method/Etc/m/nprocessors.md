# Etc?.nprocessors

### module_function def nprocessors -> Integer

有効な CPU コア数を返します。

Windows では、すべてのプロセッサグループの論理プロセッサ数を数えます。Ruby 4.0 までは、最大でも 64 を返していました。

```ruby
require 'etc'
p Etc.nprocessors # => 4
```
