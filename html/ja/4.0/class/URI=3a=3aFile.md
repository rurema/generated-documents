# class URI::File < URI::Generic

file URI を表すクラスです。

file URI は [RFC:8089] で定義されています。

このクラスでは userinfo と port は無視されます。そのため [URI::Generic#userinfo=](../method/URI=3a=3aGeneric/i/userinfo=3d.md)・[URI::Generic#user=](../method/URI=3a=3aGeneric/i/user=3d.md)・[URI::Generic#password=](../method/URI=3a=3aGeneric/i/password=3d.md) で設定しようとすると [URI::InvalidURIError](../class/URI=3a=3aInvalidURIError.md) が発生し、[URI::Generic#port=](../method/URI=3a=3aGeneric/i/port=3d.md) で設定しても port は変化しません。

```ruby title="例"
require 'uri'
u = URI.parse("file://user@example.com:8080/etc/hosts")
p u        # => #<URI::File file://example.com/etc/hosts>
p u.port   # => nil
begin
  u.user = "alice"
rescue URI::InvalidURIError
  puts "InvalidURIError"
end
# => InvalidURIError
```

## Class Methods

- [build](../method/URI=3a=3aFile/s/build.md)

## Constants

- [COMPONENT](../method/URI=3a=3aFile/c/COMPONENT.md)
- [DEFAULT_PORT](../method/URI=3a=3aFile/c/DEFAULT_PORT.md)
