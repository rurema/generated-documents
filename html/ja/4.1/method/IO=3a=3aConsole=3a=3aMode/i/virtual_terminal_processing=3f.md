# IO::Console::Mode#virtual_terminal_processing?

### def virtual_terminal_processing? -> bool
### def virtual_terminal_processing=(enabled)

出力時に仮想端末シーケンス(エスケープシーケンス)を処理するかどうかを返し、または設定します。

このメソッドは Windows でのみ使用できます。

- **param** `enabled` -- 真を指定した場合は処理を有効に、偽を指定した場合は無効にします。
