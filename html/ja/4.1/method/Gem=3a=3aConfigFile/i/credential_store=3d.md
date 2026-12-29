# Gem::ConfigFile#credential_store=

### def credential_store=(store)

API キーなどの認証情報を、平文の認証情報ファイルの代わりに認証情報ストアに保存し、そこから読み出すかどうかを設定します。

環境変数や設定ファイルの値と違って、`store` は読み替えられずにそのまま保存されます。

- **param** `store` -- 真を指定すると OS の標準の認証情報ストアを使います。名前付きのバックエンドを使う場合はその名前を文字列で指定します。偽を指定すると認証情報ファイルを使います。

- **SEE** [Gem::ConfigFile#credential_store](../../../method/Gem=3a=3aConfigFile/i/credential_store.md)
