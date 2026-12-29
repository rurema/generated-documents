# Gem::ConfigFile#use_psych

### def use_psych -> bool

YAML の読み書きに、RubyGems 内蔵の pure Ruby のシリアライザではなく Psych(C 拡張)を使うかどうかを返します。

デフォルトは偽([Gem::ConfigFile::DEFAULT_USE_PSYCH](../../../method/Gem=3a=3aConfigFile/c/DEFAULT_USE_PSYCH.md))ですが、環境変数 `RUBYGEMS_USE_PSYCH` が `true` の場合は真になります。

- **SEE** [Gem::ConfigFile#use_psych=](../../../method/Gem=3a=3aConfigFile/i/use_psych=3d.md)
