# Gem::ConfigFile#global_gem_cache

### def global_gem_cache -> bool

取得した `.gem` ファイルを、複数の Ruby で共有するグローバルキャッシュに置くかどうかを返します。

真の場合は `~/.cache/gem/gems`(環境変数 `XDG_CACHE_HOME` があればその下)に置きます。
デフォルトは偽([Gem::ConfigFile::DEFAULT_GLOBAL_GEM_CACHE](../../../method/Gem=3a=3aConfigFile/c/DEFAULT_GLOBAL_GEM_CACHE.md))ですが、環境変数 `RUBYGEMS_GLOBAL_GEM_CACHE` が `true` の場合は真になります。

- **SEE** [Gem::ConfigFile#global_gem_cache=](../../../method/Gem=3a=3aConfigFile/i/global_gem_cache=3d.md)
