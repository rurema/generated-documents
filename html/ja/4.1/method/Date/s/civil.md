# Date.civil

### def Date.civil(year = -4712, mon = 1, mday = 1, start = Date::ITALY) -> Date
### def Date.new(year = -4712, mon = 1, mday = 1, start = Date::ITALY) -> Date

暦日付に相当する日付オブジェクトを生成します。

このクラスでは、紀元前の年を天文学の流儀で勘定します。
1年の前は零年、零年の前は-1年、のようにします。
月、および月の日は負、または正の数でなければなりません (負のときは最後からの序数)。
零であってはなりません。

最後の引数は、グレゴリオ暦をつかい始めた日をあらわすユリウス日です。
省略した場合は、[Date::ITALY](../../../method/Date/c/ITALY.md) (1582年10月15日) になります。

[Date.jd](../../../method/Date/s/jd.md) も参照してください。

`mday` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `year` -- 年
- **param** `mon` -- 月
- **param** `mday` -- 日
- **param** `start` -- グレゴリオ暦をつかい始めた日をあらわすユリウス日
- **raise** `Date::Error` -- 正しくない日付になる組み合わせである場合に発生します。

```ruby title="例"
require 'date'
p Date.new(2017, 9, 20)  # => #<Date: 2017-09-20 ...>
```
