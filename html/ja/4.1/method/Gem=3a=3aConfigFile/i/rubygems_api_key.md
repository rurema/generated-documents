# Gem::ConfigFile#rubygems_api_key

### def rubygems_api_key -> String | nil
{: since="1.9.2"}

rubygems.org の API キーを返します。

未設定の場合は nil を返します。
`credential_store` 設定で認証情報ストアに保存したキーがあれば、そちらを返します。

- **SEE** [Gem::ConfigFile#rubygems_api_key=](../../../method/Gem=3a=3aConfigFile/i/rubygems_api_key=3d.md)
