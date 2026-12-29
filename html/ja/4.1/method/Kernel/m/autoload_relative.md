# Kernel?.autoload_relative

### module_function def autoload_relative(const_name, feature) -> nil

定数 const_name を最初に参照した時に、feature を呼び出し元のファイルからの
相対パスとして [Kernel?.require](../../../method/Kernel/m/require.md) するように設定します。

[Kernel?.autoload](../../../method/Kernel/m/autoload.md) と似ていますが、feature の解決方法が
[Kernel?.require_relative](../../../method/Kernel/m/require_relative.md) と同様に autoload_relative を呼び出したファイルの
ディレクトリからの相対パスになる点が異なります。

const_name には、"::" 演算子を含めることはできません。
ネストした定数を指定する方法は [Module#autoload_relative](../../../method/Module/i/autoload_relative.md) を参照してください。

const_name が autoload 設定されていて、まだ定義されてない(ロードされていない)
ときは、autoload する対象を置き換えます。const_name が(autoload ではなく)
既に定義されているときは何もしません。

相対パスは絶対パスに変換されます。この絶対パスが [Kernel?.autoload?](../../../method/Kernel/m/autoload=3f.md) の
返り値になります。

- **param** `const_name` -- 定数を String または Symbol で指定します。
- **param** `feature` -- 呼び出し元のファイルからの相対パスで、autoload する対象を指定します。

- **raise** `LoadError` -- ファイルのコンテキストなしに呼び出された場合(eval の中など)に発生します。

```ruby title="例"
autoload_relative :MyModule, "my_module.rb"
```

- **SEE** [Kernel?.autoload](../../../method/Kernel/m/autoload.md)
- **SEE** [Kernel?.require_relative](../../../method/Kernel/m/require_relative.md)
- **SEE** [Module#autoload_relative](../../../method/Module/i/autoload_relative.md)
