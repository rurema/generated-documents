# class Net::IMAP::QuotaData < Data

[Net::IMAP#getquota](../method/Net=3a=3aIMAP/i/getquota.md) や [Net::IMAP#getquotaroot](../method/Net=3a=3aIMAP/i/getquotaroot.md) で得られる、quota root の quota の情報を表すオブジェクトです。

quota root の名前と、リソースごとの使用量と上限を持ちます。

```ruby title="例"
require 'net/imap'

quota = Net::IMAP::QuotaData.new("#user/alice", [
  Net::IMAP::QuotaData::Resource.new("STORAGE", 54, 1024),
  Net::IMAP::QuotaData::Resource.new("MESSAGE", 44, 100),
])
p quota.quota_root    # => "#user/alice"
p quota.storage.usage # => 54
p quota.message.limit # => 100
p quota.mailbox       # => nil
```

詳しくは [RFC:2087] と [RFC:9208] を参照してください。

## Instance Methods

- [\[\]](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/=5b=5d.md)
- [annotation_storage](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/annotation_storage.md)
- [mailbox](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/mailbox.md)
- [message](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/message.md)
- [quota_root](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/quota_root.md)
- [resources](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/resources.md)
- [storage](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/storage.md)
- [to_deprecated_mailbox_quota](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/to_deprecated_mailbox_quota.md)
- [to_h](../method/Net=3a=3aIMAP=3a=3aQuotaData/i/to_h.md)
