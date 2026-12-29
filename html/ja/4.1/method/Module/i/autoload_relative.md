# Module#autoload_relative

### def autoload_relative(const_name, feature) -> nil

定数 const_name を最初に参照した時に、feature を呼び出し元のファイルからの
相対パスとして [Kernel?.require](../../../method/Kernel/m/require.md) するように設定します。

[Module#autoload](../../../method/Module/i/autoload.md) と似ていますが、feature の解決方法が
[Kernel?.require_relative](../../../method/Kernel/m/require_relative.md) と同様に autoload_relative を呼び出したファイルの
ディレクトリからの相対パスになる点が異なります。

const_name が autoload 設定されていて、まだ定義されてない(ロードされていない)
ときは、autoload する対象を置き換えます。const_name が(autoload ではなく)
既に定義されているときは何もしません。

相対パスは絶対パスに変換されます。この絶対パスが [Module#autoload?](../../../method/Module/i/autoload=3f.md) の
返り値になります。

- **param** `const_name` -- [String](../../../class/String.md) または [Symbol](../../../class/Symbol.md) で指定します。
       なお、const_name には、"::" 演算子を含めることはできません。
       つまり、`self` の直下に定義された定数しか指定できません。

- **param** `feature` -- 呼び出し元のファイルからの相対パスで、autoload する対象を指定します。

- **raise** `LoadError` -- ファイルのコンテキストなしに呼び出された場合(eval の中など)に発生します。

```ruby title="例"
module A
end
A.autoload_relative(:B, "b.rb")
```

- **SEE** [Module#autoload](../../../method/Module/i/autoload.md)
- **SEE** [Kernel?.autoload_relative](../../../method/Kernel/m/autoload_relative.md)
- **SEE** [Kernel?.require_relative](../../../method/Kernel/m/require_relative.md)
