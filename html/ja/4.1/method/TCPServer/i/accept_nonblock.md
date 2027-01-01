# TCPServer#accept_nonblock

### def accept_nonblock(exception: true) -> TCPSocket | :wait_readable

ソケットをノンブロッキングモードに設定した後、
[man:accept(2)] を呼び出します。

返り値は [TCPServer#accept](../../../method/TCPServer/i/accept.md) と同じです。

[man:accept(2)] がエラーになった場合、
EAGAIN, EINTR を含め例外 [Errno::EXXX](../../../class/Errno=3a=3aEXXX.md) が発生します。

- **param** `exception` -- false を指定すると、[IO::WaitReadable](../../../class/IO=3a=3aWaitReadable.md) を extend した例外を発生させる代わりに `:wait_readable` を返します。

- **raise** `Errno::EXXX` -- [man:accept(2)] がエラーになった場合に発生します。
