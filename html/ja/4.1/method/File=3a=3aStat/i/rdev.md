# File::Stat#rdev

### def rdev -> Integer

デバイスタイプ(スペシャルファイルのみ)を返します。

Windows では、[File::Stat#dev](../../../method/File=3a=3aStat/i/dev.md) と同じくボリュームシリアル番号を返します。

```ruby
fs = File::Stat.new($0)
#例
p fs.rdev     # => 2
```
