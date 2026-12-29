# IO::Console::Mode#min=

### def min=(min)

入力操作 (read) 時に受信したい最小のバイト数(termios の VMIN)を設定します。

- **param** `min` -- 最小のバイト数を整数で指定します。nil を指定した場合は 1 になります。0 から 255 の範囲外の値を指定した場合は 255 になります。

termios を利用できない環境(Windows)では何もしません。
