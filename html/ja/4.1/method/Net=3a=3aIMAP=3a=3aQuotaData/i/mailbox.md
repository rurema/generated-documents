# Net::IMAP::QuotaData#mailbox

### def mailbox -> Net::IMAP::QuotaData::Resource | nil

MAILBOX のリソース(メールボックスの数)を返します。

該当するリソースがなければ nil を返します。

[Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) の `mailbox` は quota root の名前を返すので、意味が異なります。
