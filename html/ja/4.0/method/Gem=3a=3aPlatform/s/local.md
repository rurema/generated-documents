# Gem::Platform.local

### def Gem::Platform.local(refresh: false) -> Gem::Platform

現在の実行環境のプラットフォームを表す [Gem::Platform](../../../class/Gem=3a=3aPlatform.md) を返します。

実行中の Ruby のアーキテクチャ名から作り、一度作った結果は保持して次回以降も使い回します。
`refresh` に真を指定すると、保持している結果を使わずに作り直します。

- **param** `refresh` -- 真を指定すると、保持している結果を捨てて作り直します。デフォルトは偽です。

- **SEE** [Gem?.platforms](../../../method/Gem/m/platforms.md), [Gem::Platform::RUBY](../../../method/Gem=3a=3aPlatform/c/RUBY.md)
