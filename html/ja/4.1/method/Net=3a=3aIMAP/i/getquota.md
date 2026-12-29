# Net::IMAP#getquota

### def getquota(quota_root) -> [Net::IMAP::QuotaData]

GETQUOTA コマンドを送って指定した quota root の quota の情報を返します。

引数はメールボックス名ではなく quota root 名です。
メールボックスに適用される quota root の名前は [Net::IMAP#getquotaroot](../../../method/Net=3a=3aIMAP/i/getquotaroot.md) で調べられます。
quota の情報は [Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) オブジェクトの配列で得られます。
[Net::IMAP::Config#use_deprecated_mailbox_quota](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/use_deprecated_mailbox_quota.md) が false でない場合は [Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) オブジェクトの配列になります。

詳しくは [RFC:2087] と [RFC:9208] を見てください。
このコマンドは [Net::IMAP#capability](../../../method/Net=3a=3aIMAP/i/capability.md) の返り値を見ることで利用可能かどうか判断できます。

- **param** `quota_root` -- quota 情報を得たい quota root 名(文字列)
- **raise** `Net::IMAP::NoResponseError` -- 指定した quota root がない場合に発生します
