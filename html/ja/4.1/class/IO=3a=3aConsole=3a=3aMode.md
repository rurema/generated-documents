# class IO::Console::Mode < Object

端末の入出力モードを表すクラスです。

現在のモードは [IO#console_mode](../method/IO/i/console_mode.md) で取得します。`new` でインスタンスを作ることは
できません。取得したモードは `dup` でコピーできます。

このクラスのメソッドは `self` が保持するモードの値を変更するだけで、端末には
反映されません。変更したモードを端末に反映するには [IO#console_mode=](../method/IO/i/console_mode=3d.md) に渡してください。

Ruby 4.1 で `IO::ConsoleMode` から `IO::Console::Mode` に改名されました。
旧名の `IO::ConsoleMode` は非推奨の別名として残っていますが、参照すると非推奨の警告が出ます。

```ruby
require "io/console"
mode = STDIN.console_mode
noecho = mode.dup
noecho.echo = false
STDIN.console_mode = noecho  # エコーバックを無効にする
begin
  password = STDIN.gets
ensure
  STDIN.console_mode = mode  # 元に戻す
end
```

- **SEE** [IO#console_mode](../method/IO/i/console_mode.md), [IO#console_mode=](../method/IO/i/console_mode=3d.md)

## Instance Methods

- [echo](../method/IO=3a=3aConsole=3a=3aMode/i/echo.md)
- [echo?](../method/IO=3a=3aConsole=3a=3aMode/i/echo=3f.md)
- [echo=](../method/IO=3a=3aConsole=3a=3aMode/i/echo=3d.md)
- [min](../method/IO=3a=3aConsole=3a=3aMode/i/min.md)
- [min=](../method/IO=3a=3aConsole=3a=3aMode/i/min=3d.md)
- [raw](../method/IO=3a=3aConsole=3a=3aMode/i/raw.md)
- [raw!](../method/IO=3a=3aConsole=3a=3aMode/i/raw=21.md)
- [time](../method/IO=3a=3aConsole=3a=3aMode/i/time.md)
- [time=](../method/IO=3a=3aConsole=3a=3aMode/i/time=3d.md)
- [virtual_terminal_processing=](../method/IO=3a=3aConsole=3a=3aMode/i/virtual_terminal_processing=3d.md)
- [virtual_terminal_processing?](../method/IO=3a=3aConsole=3a=3aMode/i/virtual_terminal_processing=3f.md)
- [wrap_at_eol_output=](../method/IO=3a=3aConsole=3a=3aMode/i/wrap_at_eol_output=3d.md)
- [wrap_at_eol_output?](../method/IO=3a=3aConsole=3a=3aMode/i/wrap_at_eol_output=3f.md)
