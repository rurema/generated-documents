# Date.jd

### def Date.jd(jd = 0, start = Date::ITALY) -> Date

ユリウス日に相当する日付オブジェクトを生成します。

このクラスのいくつかの重要なメソッドで、負のユリウス日は保証されません。

[Date.new](../../../method/Date/s/new.md) も参照してください。

`jd` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `jd` -- ユリウス日
- **param** `start` -- グレゴリオ暦をつかい始めた日をあらわすユリウス日
