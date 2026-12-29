# Date.commercial

### def Date.commercial(cwyear = -4712, cweek = 1, cwday = 1, start = Date::ITALY) -> Date

暦週日付に相当する日付オブジェクトを生成します。

週、および週の日 (曜日) は負、または正の数でなければなりません(負のときは最後からの序数)。
零であってはなりません。

このメソッドに改暦前の日付を与えることはできません。

[Date.jd](../../../method/Date/s/jd.md)、および [Date.new](../../../method/Date/s/new.md) も参照してください。

`cwday` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `cwyear` -- 年
- **param** `cweek` -- 週
- **param** `cwday` -- 週の日 (曜日)
- **param** `start` -- グレゴリオ暦をつかい始めた日をあらわすユリウス日
- **raise** `Date::Error` -- 正しくない日付になる組み合わせである場合に発生します。
