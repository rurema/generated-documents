# Net::IMAP::Config#use_deprecated_mailbox_quota

### def use_deprecated_mailbox_quota -> Symbol | false

QUOTA 応答を非推奨の [Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) に変換するかどうかと、その変換方法を返します。

false の場合は変換せず、[Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) のままにします。
既定値は false です。
版ごとの既定値は、`0.5` 以前が `:bug_compatible`、`0.6` が `:storage_or_first`、`0.7` 以降が false です。


- **SEE** [Net::IMAP::Config#use_deprecated_mailbox_quota=](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/use_deprecated_mailbox_quota=3d.md)
