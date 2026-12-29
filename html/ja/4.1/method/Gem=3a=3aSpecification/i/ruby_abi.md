# Gem::Specification#ruby_abi

### def ruby_abi -> String | nil

この gem が対象とする Ruby の ABI を、[Gem::Specification#required_ruby_version](../../../method/Gem=3a=3aSpecification/i/required_ruby_version.md) から求めて `"X.Y"` 形式の文字列で返します。

`required_ruby_version` が `~> X.Y.0` の形式の単一の条件である場合だけ ABI を求められます。
それ以外の場合は nil を返します。

- **SEE** [Gem::Specification#required_ruby_version](../../../method/Gem=3a=3aSpecification/i/required_ruby_version.md), [Gem?.ruby_abi](../../../method/Gem/m/ruby_abi.md)
