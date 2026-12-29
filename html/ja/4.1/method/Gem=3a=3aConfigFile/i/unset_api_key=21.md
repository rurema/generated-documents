# Gem::ConfigFile#unset_api_key!

### def unset_api_key! -> [bool, bool]
{: since="2.5.0"}

認証情報ファイルを削除して、すべての API キーを消します。

認証情報ストアに保存されているキーも消します。

- **return** -- 認証情報ストアのキーを消せたかどうかと、認証情報ファイルを消せたかどうかの 2 要素の配列を返します。認証情報ストアを使っていない場合や、使えない場合は、1 つ目の要素は真です。

- **SEE** [Gem::ConfigFile#credentials_path](../../../method/Gem=3a=3aConfigFile/i/credentials_path.md)
