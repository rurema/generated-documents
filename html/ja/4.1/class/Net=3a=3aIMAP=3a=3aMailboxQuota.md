# class Net::IMAP::MailboxQuota < Struct

[Net::IMAP#getquota](../method/Net=3a=3aIMAP/i/getquota.md) や [Net::IMAP#getquotaroot](../method/Net=3a=3aIMAP/i/getquotaroot.md) で得られる
quota の情報を表すオブジェクトです。

このクラスは非推奨で、将来の net-imap で削除される予定です。
かわりに [Net::IMAP::QuotaData](../class/Net=3a=3aIMAP=3a=3aQuotaData.md) を使います。
[Net::IMAP::Config#use_deprecated_mailbox_quota](../method/Net=3a=3aIMAP=3a=3aConfig/i/use_deprecated_mailbox_quota.md) が既定値の false の場合、このクラスのオブジェクトは返されません。

詳しくは [RFC:2087] を参照してください。

## Instance Methods

- [mailbox](../method/Net=3a=3aIMAP=3a=3aMailboxQuota/i/mailbox.md)
- [quota](../method/Net=3a=3aIMAP=3a=3aMailboxQuota/i/quota.md)
- [usage](../method/Net=3a=3aIMAP=3a=3aMailboxQuota/i/usage.md)
