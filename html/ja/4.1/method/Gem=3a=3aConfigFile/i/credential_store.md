# Gem::ConfigFile#credential_store

### def credential_store -> bool | String

API キーなどの認証情報を、平文の認証情報ファイルの代わりに認証情報ストアに保存し、そこから読み出すかどうかを返します。

実験的な機能です。
真の場合は、OS の標準の認証情報ストア(macOS の Keychain、Linux の Secret Service、Windows の Credential Manager)が使える環境でそれを使います。
文字列の場合は、サードパーティの gem が登録した名前付きのバックエンド(例: `"1password"`)を使います。
偽の場合は認証情報ファイルを使います。デフォルトは偽([Gem::ConfigFile::DEFAULT_CREDENTIAL_STORE](../../../method/Gem=3a=3aConfigFile/c/DEFAULT_CREDENTIAL_STORE.md))です。

環境変数 `RUBYGEMS_CREDENTIAL_STORE` で初期値を指定でき、設定ファイルの `credential_store` キーがあればそちらが優先されます。
環境変数と設定ファイルの値は、大文字小文字を区別せず `true`・`1`・`yes`・`on`・`t`・`y` のいずれかなら真に、`false`・`0`・`no`・`off`・`f`・`n` のいずれかなら偽に読み替えられます。
空の値は無視され、それ以外の値はバックエンド名の文字列としてそのまま使われます。

- **SEE** [Gem::ConfigFile#credential_store=](../../../method/Gem=3a=3aConfigFile/i/credential_store=3d.md), [Gem::ConfigFile#api_keys](../../../method/Gem=3a=3aConfigFile/i/api_keys.md), [Gem::ConfigFile#rubygems_api_key](../../../method/Gem=3a=3aConfigFile/i/rubygems_api_key.md), [Gem::ConfigFile#set_api_key](../../../method/Gem=3a=3aConfigFile/i/set_api_key.md)
