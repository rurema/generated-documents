# DateTime.civil

### def DateTime.civil(year = -4712, mon = 1, mday = 1, hour = 0, min = 0, sec = 0, offset = 0, start = Date::ITALY) -> DateTime
### def DateTime.new(year = -4712, mon = 1, mday = 1, hour = 0, min = 0, sec = 0, offset = 0, start = Date::ITALY) -> DateTime

暦日付に相当する日時オブジェクトを生成します。

時差の単位は日です。
Ruby 1.8.6 以降では、"+0900" のような時差をあらわす文字列もつかえます。

`"+9.5"` のように時を小数で表した時差の文字列は非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。将来のバージョンでは小数部分が無視されます。

- **param** `year` -- 年
- **param** `mon` -- 月
- **param** `mday` -- 日
- **param** `hour` -- 時
- **param** `min` -- 分
- **param** `sec` -- 秒
- **param** `offset` -- 時差
- **param** `start` -- グレゴリオ暦をつかい始めた日をあらわすユリウス日
- **raise** `ArgumentError` -- 正しくない日時
