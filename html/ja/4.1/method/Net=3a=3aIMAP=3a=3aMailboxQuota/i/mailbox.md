# Net::IMAP::MailboxQuota#mailbox

### def mailbox -> String

quota が設定されている quota root の名前を返します。

メソッド名は `mailbox` ですが、返すのはメールボックスの名前ではありません。
1 つの quota root が複数のメールボックスに適用されることも、1 つのメールボックスに複数の quota root が適用されることもあります。
