# OpenSSL::SSL::SSLContext#ca_file=

### def ca_file=(ca)

接続相手の検証のために使う、信頼している CA 証明書ファイルのパスを設定します。

ファイルは以下のように複数の証明書を含んでいても構いません。

```text
(ここに証明書の説明)

-----BEGIN CERTIFICATE-----
... (CA certificate in base64 encoding) ...
-----END CERTIFICATE-----

(ここに証明書の説明)

-----BEGIN CERTIFICATE-----
... (CA certificate in base64 encoding) ...
-----END CERTIFICATE-----
```

デフォルトは nil です。

[OpenSSL::SSL::SSLContext#cert_store=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/cert_store=3d.md) との併用は非推奨です。併用すると [OpenSSL::SSL::SSLContext#setup](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/setup.md) の際に警告が出て、`ca` のファイルの証明書は `cert_store` に指定した証明書ストアに追加されます。将来のバージョンではエラーになる予定です。代わりに [OpenSSL::X509::Store#add_file](../../../method/OpenSSL=3a=3aX509=3a=3aStore/i/add_file.md) で証明書ストアに追加し、`cert_store` だけを設定してください。

- **param** `ca` -- CA証明書ファイルのパス文字列
- **SEE** [OpenSSL::SSL::SSLContext#ca_file=](../../../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/i/ca_file=3d.md)
