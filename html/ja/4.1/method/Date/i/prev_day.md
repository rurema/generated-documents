# Date#prev_day

### def prev_day(n = 1) -> Date

n 日前を返します。

`self` が [DateTime](../../../class/DateTime.md) でない場合、`n` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `n` -- 日数
