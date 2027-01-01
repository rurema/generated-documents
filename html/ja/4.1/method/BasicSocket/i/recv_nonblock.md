# BasicSocket#recv_nonblock

### def recv_nonblock(maxlen, flags = 0, outbuf = nil, exception: true) -> String | :wait_readable | nil

ソケットをノンブロッキングモードに設定した後、
[man:recvfrom(2)] でソケットからデータを受け取ります。

引数、返り値は [BasicSocket#recv](../../../method/BasicSocket/i/recv.md) と同じです。
すなわち、TCP や UNIXSocket のようなストリームソケットで接続が閉じられている場合 (EOF) は nil を返します。

[man:recvfrom(2)] がエラーになった場合、
EAGAIN, EINTR を含め例外 [Errno::EXXX](../../../class/Errno=3a=3aEXXX.md) が発生します。

- **param** `maxlen` -- 受け取る文字列の最大の長さを指定します。

- **param** `flags` -- [man:recv(2)] を参照してください。

- **param** `outbuf` -- 受け取ったデータを格納する文字列を指定します。

- **param** `exception` -- false を指定すると、[IO::WaitReadable](../../../class/IO=3a=3aWaitReadable.md) を extend した例外を発生させる代わりに `:wait_readable` を返します。

- **raise** `IOError` --

- **raise** `Errno::EXXX` -- [man:recvfrom(2)] がエラーになった場合などに発生します。

- **SEE** [bug:19012]
