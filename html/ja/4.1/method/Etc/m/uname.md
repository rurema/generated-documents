# Etc?.uname

### module_function def uname -> {Symbol => String}

[man:uname(2)] で取得したシステム情報を [Hash](../../../class/Hash.md) で返します。

Windows では、`:release` と `:version` が実際の Windows のバージョンになります。Ruby 4.0 までは、Windows 8.1 以降でも 6.2.9200 になっていました。また、arm64 の Windows では `:machine` が `"ARM64"` になります(Ruby 4.0 までは `"unknown"` でした)。

- **return** -- 少なくとも :sysname, :nodename, :release, :version, :machine の
        5 つのキーを持つ [Hash](../../../class/Hash.md) を返します。

```ruby title="例"
require 'etc'
require 'pp'

pp Etc.uname
# => {sysname: "Linux",
#     nodename: "boron",
#     release: "2.6.18-6-xen-686",
#     version: "#1 SMP Thu Nov 5 19:54:42 UTC 2009",
#     machine: "i686"}
```
