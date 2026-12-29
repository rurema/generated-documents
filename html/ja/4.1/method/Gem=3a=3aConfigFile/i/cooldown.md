# Gem::ConfigFile#cooldown

### def cooldown -> Integer

新しく公開された gem の版を、インストールや更新の対象にするまで待つ日数(cooldown)を返します。

0 の場合は待ちません。デフォルトは 0([Gem::ConfigFile::DEFAULT_COOLDOWN](../../../method/Gem=3a=3aConfigFile/c/DEFAULT_COOLDOWN.md))です。
Bundler の `cooldown` 設定も読み込まれ、この設定との長い方が使われます。
非負の整数として読めない値は、警告が出力されたうえで無視されます。

- **SEE** [Gem::ConfigFile#cooldown=](../../../method/Gem=3a=3aConfigFile/i/cooldown=3d.md)
