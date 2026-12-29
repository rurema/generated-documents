# IO::Console::Mode#min

### def min -> Integer | nil

入力操作 (read) 時に受信したい最小のバイト数(termios の VMIN)を返します。

termios を利用できない環境(Windows)では nil を返します。

- **SEE** [IO#raw](../../../method/IO/i/raw.md)
