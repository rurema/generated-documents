# IO::Console::Mode#time=

### def time=(time)

入力操作 (read) がタイムアウトするまでの秒数(termios の VTIME)を設定します。

- **param** `time` -- 秒数を数値で指定します。0.1 秒単位に切り捨てられ、25.5 秒を超える値は 25.5 秒になります。nil を指定した場合は 0 になります。

termios を利用できない環境(Windows)では何もしません。
