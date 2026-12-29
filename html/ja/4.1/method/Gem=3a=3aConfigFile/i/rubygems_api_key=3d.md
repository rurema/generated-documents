# Gem::ConfigFile#rubygems_api_key=

### def rubygems_api_key=(api_key)
{: since="1.9.2"}

rubygems.org の API キーを設定し、認証情報ファイルに書き込みます。
`credential_store` 設定が有効なときは、認証情報ファイルではなく認証情報ストアに保存します。
ストアに保存できなかった場合は、警告を出力して認証情報ファイルに書き込みます。

- **param** `api_key` -- API キーを文字列で指定します。

- **SEE** [Gem::ConfigFile#rubygems_api_key](../../../method/Gem=3a=3aConfigFile/i/rubygems_api_key.md), [Gem::ConfigFile#set_api_key](../../../method/Gem=3a=3aConfigFile/i/set_api_key.md)
