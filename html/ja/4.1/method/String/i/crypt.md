# String#crypt

### def crypt(salt) -> String

self と salt から暗号化された文字列を生成して返します。
salt には英数字、ドット (「.」)、スラッシュ (「/」) から構成される、
2 バイト以上の文字列を指定します。

暗号化された文字列から暗号化前の文字列 (self) を求めることは一般に困難で、
self を知っている者のみが同じ暗号化された文字列を生成できます。
このことから self を知っているかどうかの認証に使うことが出来ます。

salt には、以下の様になるべくランダムな文字列を選ぶべきです。
他にも [ruby-list:29297] などがあります。

注意:

  - Ruby 2.6 から非推奨になっており、Ruby 4.2 で削除される予定です。呼び出すと警告が出ます。
    より安全な bcrypt や argon2 の gem への移行を推奨します。引き続き必要な場合は、警告の出ない
    string-crypt gem の使用を検討してください。
  - crypt の処理は [man:crypt(3)] の実装に依存しています。
    従って、crypt で処理される内容の詳細や salt の与え方については、
    利用環境の [man:crypt(3)] 等を見て確認してください。
  - crypt の結果は利用環境が異なると変わる場合があります。
    crypt の結果を、異なる利用環境間で使用する場合には注意して下さい。
  - 典型的な DES を使用した [man:crypt(3)] の場合、
    self の最初の 8 バイト、salt の最初の 2 バイトだけが使用されます。

- **param** `salt` --    文字列を暗号化するための鍵となる文字列。
             英数字・「.」・「/」のいずれかで構成される 2 バイト以上の文字列
- **raise** `NotImplementedError` -- [man:crypt(3)] が利用できない環境で呼び出した場合に発生します。

```ruby title="例"
# パスワードの暗号化
salt = [rand(64),rand(64)].pack("C*").tr("\x00-\x3f","A-Za-z0-9./")
passwd.crypt(salt)

# UNIX のログイン認証
require 'etc'

def valid_login?(user, password)
  ent = Etc.getpwnam(user)
  password.crypt(ent.passwd) == ent.passwd
end

p valid_login?("taro", "password")   # => 真偽値が得られる
```
