# IO#console_mode=

### def console_mode -> IO::Console::Mode
{: since="2.7.0"}
### def console_mode=(mode)
{: since="2.7.0"}

現在の端末の入出力モードを取得し、または設定します。

`console_mode` は現在のモードを表す [IO::Console::Mode](../../../class/IO=3a=3aConsole=3a=3aMode.md) のインスタンスを返します。
`console_mode=` は mode に指定したモードを端末に設定します。[IO#raw](../../../method/IO/i/raw.md) などでモードを
変更する前に `console_mode` で現在の状態を取得しておき、後で `console_mode=` に渡して
元に戻す、という使い方ができます。

```ruby
require "io/console"
mode = STDIN.console_mode
begin
  STDIN.console_mode = mode.raw
  # raw モードでの処理
ensure
  STDIN.console_mode = mode
end
```

- **param** `mode` -- 設定するモードを表す、`console_mode` が返すのと同じクラスのオブジェクトです。
- **raise** `TypeError` -- mode がモードを表すオブジェクトでない場合に発生します。
- **SEE** [IO::Console::Mode](../../../class/IO=3a=3aConsole=3a=3aMode.md)
