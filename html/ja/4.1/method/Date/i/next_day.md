# Date#next_day

### def next_day(n = 1) -> Date

n 日後を返します。

[Date#succ](../../../method/Date/i/succ.md) も参照してください。

`self` が [DateTime](../../../class/DateTime.md) でない場合、`n` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `n` -- 日数
