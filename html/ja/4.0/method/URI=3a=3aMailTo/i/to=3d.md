# URI::MailTo#to=

### def to=(s)

自身の e-mail アドレスを文字列で設定します。

- **param** `s` -- 自身の e-mail アドレスを文字列で指定します。

- **raise** `URI::InvalidComponentError` -- 不正な引数 s に対して発生します。

```ruby title="例"
require 'uri'
m = URI("mailto:nospam@example.com")
m.to = "nospaaaam@example.com"
p m                                        # => #<URI::MailTo mailto:nospaaaam@example.com>
```
