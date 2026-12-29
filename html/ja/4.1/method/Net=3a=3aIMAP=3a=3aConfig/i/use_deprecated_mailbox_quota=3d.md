# Net::IMAP::Config#use_deprecated_mailbox_quota=

### def use_deprecated_mailbox_quota=(val)

QUOTA 応答を非推奨の [Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) に変換するかどうかと、その変換方法を設定します。

値の意味は次のとおりです。
変換の詳細は [Net::IMAP::QuotaData#to_deprecated_mailbox_quota](../../../method/Net=3a=3aIMAP=3a=3aQuotaData/i/to_deprecated_mailbox_quota.md) を参照してください。

- false のときは変換せず、[Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) のままにします。
- `:storage_or_nil` のときは、STORAGE の値を使って [Net::IMAP::MailboxQuota](../../../class/Net=3a=3aIMAP=3a=3aMailboxQuota.md) に変換します。
- `:storage_or_first` のときは、STORAGE の値を、なければ最初のリソースの値を使って変換します。
- `:bug_compatible` のときは、以前の版と同じように変換します。リソースが 2 つ以上ある応答は解析に失敗します。

- **param** `val` -- false、`:storage_or_nil`、`:storage_or_first`、`:bug_compatible` のいずれか
- **raise** `ArgumentError` -- 上記以外の値を指定した場合に発生します。

```ruby title="例"
require 'net/imap'

config = Net::IMAP::Config.new
config.use_deprecated_mailbox_quota = :storage_or_nil
p config.use_deprecated_mailbox_quota # => :storage_or_nil
```

- **SEE** [Net::IMAP::Config#use_deprecated_mailbox_quota](../../../method/Net=3a=3aIMAP=3a=3aConfig/i/use_deprecated_mailbox_quota.md)
