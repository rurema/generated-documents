# Gem?.global_gem_cache_path

### module_function def global_gem_cache_path -> String

[Gem::ConfigFile#global_gem_cache](../../../method/Gem=3a=3aConfigFile/i/global_gem_cache.md) が真のときに、複数の Ruby で共有するグローバルキャッシュとして `.gem` ファイルを置くディレクトリのパスを返します。

パスは、環境変数 `XDG_CACHE_HOME` があればその下の `gem/gems`、無ければ `~/.cache/gem/gems` です。

- **SEE** [Gem::ConfigFile#global_gem_cache](../../../method/Gem=3a=3aConfigFile/i/global_gem_cache.md)
