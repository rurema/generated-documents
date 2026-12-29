# File::Stat#dev

### def dev -> String

デバイス番号(ファイルシステム)を返します。

Windows では、ボリュームシリアル番号を返します。
そのため、`subst` コマンドで割り当てたドライブや UNC 共有を経由した別のパスでも、同じファイルであれば `dev` と `ino` が一致します。

```ruby
fs = File::Stat.new($0)
p fs.dev
#例
# => 2
```
