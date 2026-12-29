# Gem?.use_psych?

### module_function def use_psych? -> bool

YAML の読み書きに Psych(C 拡張)を使う設定になっているかどうかを返します。

環境変数 `RUBYGEMS_USE_PSYCH` が `true` の場合か、設定ファイルの `use_psych` が真の場合に真を返します。
ただし、RubyGems が YAML を読み書きする準備をする(`Gem.load_yaml` を呼ぶ)までは、設定にかかわらず偽を返します。

- **SEE** [Gem::ConfigFile#use_psych](../../../method/Gem=3a=3aConfigFile/i/use_psych.md)
