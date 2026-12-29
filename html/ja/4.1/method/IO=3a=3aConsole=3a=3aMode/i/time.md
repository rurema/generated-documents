# IO::Console::Mode#time

### def time -> Rational | nil

入力操作 (read) がタイムアウトするまでの秒数(termios の VTIME)を [Rational](../../../class/Rational.md) で返します。
値は 0.1 秒単位です。

termios を利用できない環境(Windows)では nil を返します。

- **SEE** [IO#raw](../../../method/IO/i/raw.md)
