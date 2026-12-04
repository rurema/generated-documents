# Gem::Specification.find_unloaded_by_path

### def Gem::Specification.find_unloaded_by_path(path) -> Gem::Specification | nil
{: since="4.0.2"}

指定した `path` にマッチするファイルを含む仕様書のうち、同じ名前の gem がまだ読み込まれていないものの中からもっとも合致するものを返します。

[Gem::Specification.find_inactive_by_path](../../../method/Gem=3a=3aSpecification/s/find_inactive_by_path.md) は activate されていない仕様書から探しますが、このメソッドは [Gem?.loaded_specs](../../../method/Gem/m/loaded_specs.md) に同じ名前の gem がある仕様書を除きます。

見つからなかった場合は nil を返します。

- **param** `path` -- 探すファイルのパスを指定します。

- **SEE** [Gem::Specification.find_inactive_by_path](../../../method/Gem=3a=3aSpecification/s/find_inactive_by_path.md), [Gem::Specification.find_by_path](../../../method/Gem=3a=3aSpecification/s/find_by_path.md)
