# Net::IMAP::QuotaData#to_deprecated_mailbox_quota

### def to_deprecated_mailbox_quota(behavior) -> Net::IMAP::MailboxQuota

非推奨の [Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) に変換します。

[Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) は 1 つのリソースしか表せないため、どのリソースを使うかを `behavior` で指定します。
指定できる値は `:storage_or_nil`、`:storage_or_first`、`:bug_compatible` で、意味は [Net::IMAP::Config#use_deprecated_mailbox_quota=](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/use_deprecated_mailbox_quota=3d.md) と同じです。
`:storage_or_nil` と `:storage_or_first` は、STORAGE 以外のリソースがあると警告を出します。
使うリソースがない場合、変換後の `usage` と `quota` は nil になります。

- **param** `behavior` -- 変換の方法を表すシンボル
- **raise** `Net::IMAP::DataFormatError` -- `behavior` が `:bug_compatible` で、リソースが 2 つ以上ある場合に発生します。

```ruby title="例"
require 'net/imap'

resource = Net::IMAP::QuotaData::Resource.new("STORAGE", 10, 512)
quota = Net::IMAP::QuotaData.new("", [resource])
p quota.to_deprecated_mailbox_quota(:storage_or_nil)
# => #<struct Net::IMAP::MailboxQuota mailbox="", usage="10", quota="512">
```
