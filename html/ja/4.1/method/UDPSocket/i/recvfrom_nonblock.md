# UDPSocket#recvfrom_nonblock

### def recvfrom_nonblock(maxlen, flags=0, outbuf=nil, exception: true) -> [String, Array] | :wait_readable

ソケットをノンブロッキングモードに設定した後、
[man:recvfrom(2)] でソケットからデータを受け取ります。

maxlen で受け取るデータの最大バイト数を指定します。

flags はフラグで、Socket::MSG_* の bitwise OR を渡します。
詳しくは [man:recvfrom(2)] を参照してください。

返り値はデータの文字列と送り元のアドレス情報の
2要素の配列となります。

[man:recvfrom(2)] がエラーになった場合、
Errno::EAGAIN, Errno::EINTR を含め例外 [Errno::EXXX](../../../class/Errno=3a=3aEXXX.md) が発生します。
Errno::EWOULDBLOCK、Errno::EAGAIN のような待ってからリトライすることが可能であることを意味する例外には、[IO::WaitReadable](../../../class/IO=3a=3aWaitReadable.md) が extend
されています。

```ruby
require 'socket'
s1 = UDPSocket.new
s1.bind("127.0.0.1", 0)
s2 = UDPSocket.new
s2.bind("127.0.0.1", 0)
s2.connect(*s1.addr.values_at(3,1))
s1.connect(*s2.addr.values_at(3,1))
s1.send "aaa", 0
begin # emulate blocking recvfrom
  p s2.recvfrom_nonblock(10)  
  # => ["aaa", ["AF_INET", 33302, "localhost.localdomain", "127.0.0.1"]]
rescue IO::WaitReadable
  IO.select([s2])
  retry
end
```

- **param** `maxlen` -- 受け取るデータの最大バイト数
- **param** `flags` -- フラグ
- **param** `outbuf` -- 受け取ったデータを格納する文字列を指定します。
- **param** `exception` -- false を指定すると、[IO::WaitReadable](../../../class/IO=3a=3aWaitReadable.md) を extend した例外を発生させる代わりに `:wait_readable` を返します。
- **SEE** [IPSocket#recvfrom](../../../method/IPSocket/i/recvfrom.md)
