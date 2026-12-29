# Date#step

### def step(limit, step = 1){|date| ...} -> self
### def step(limit, step = 1) -> Enumerator

ブロックの評価を繰り返します。ブロックは日付オブジェクトをとります。
limit は日付オブジェクトでなければなりません、また step は非零でなければなりません。

`self` が [DateTime](../../../class/DateTime.md) でない場合、`step` に整数でない値を指定することは非推奨で、`Warning[:deprecated]` が真のとき警告が出ます。時刻が必要な場合は [DateTime](../../../class/DateTime.md) を使ってください。

- **param** `limit` -- 日付オブジェクト
- **param** `step` -- 歩幅

- **SEE** [Date#downto](../../../method/Date/i/downto.md), [Date#upto](../../../method/Date/i/upto.md)
