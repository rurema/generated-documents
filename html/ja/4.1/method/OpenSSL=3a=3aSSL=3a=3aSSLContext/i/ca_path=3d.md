# OpenSSL::SSL::SSLContext#ca_path=

### def ca_path=(ca)

接続相手の証明書の検証のために使う、信頼している CA 証明書ファイルを含むディレクトリを設定します。

そのディレクトリに含まれる証明書のファイル名は証明書のハッシュ値文字列でなければなりません。

[OpenSSL::SSL::SSLContext#cert_store=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/cert_store=3d.md) との併用は非推奨です。併用すると [OpenSSL::SSL::SSLContext#setup](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/setup.md) の際に警告が出て、`ca` のディレクトリは `cert_store` に指定した証明書ストアの検索対象に追加されます。将来のバージョンではエラーになる予定です。代わりに [OpenSSL::X509::Store#add_path](../../../method/OpenSSL=3a=3aX509=3a=3aStore/i/add_path.md) で証明書ストアに追加し、`cert_store` だけを設定してください。

- **param** `ca` -- CA 証明書ファイルを含むディレクトリ名文字列
- **SEE** [OpenSSL::SSL::SSLContext#ca_path](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/ca_path.md)
