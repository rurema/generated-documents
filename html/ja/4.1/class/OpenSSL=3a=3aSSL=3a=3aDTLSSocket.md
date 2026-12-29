# class OpenSSL::SSL::DTLSSocket < OpenSSL::SSL::SSLSocket

DTLS(Datagram Transport Layer Security)で通信するためのクラスです。

[OpenSSL::SSL::SSLSocket](../class/OpenSSL=3a=3aSSL=3a=3aSSLSocket.md) のサブクラスで、1 つの DTLSSocket が 1 つの相手との接続を表します。
コンテキストには [OpenSSL::SSL::SSLContext.dtls](../method/OpenSSL=3a=3aSSL=3a=3aSSLContext/s/dtls.md) で生成したものを使います。
下位のソケット(通常は [UDPSocket](../class/UDPSocket.md))は、[OpenSSL::SSL::SSLSocket#accept](../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/accept.md) する側でもあらかじめ相手に接続しておく必要があります。

OpenSSL 3.2 以降で DTLS が有効な場合にのみ定義されます。

### 再送

ブロックするメソッドは、下位のソケットを待つ間に [OpenSSL::SSL::DTLSSocket#handle_events](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/handle_events.md) を呼び出して再送を行います。
[OpenSSL::SSL::SSLSocket#connect_nonblock](../method/OpenSSL=3a=3aSSL=3a=3aSSLSocket/i/connect_nonblock.md) などのノンブロッキングのメソッドを使うプログラムは、ハンドシェイクの後も含めて、[OpenSSL::SSL::DTLSSocket#event_timeout](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/event_timeout.md) の秒数が経過したら [OpenSSL::SSL::DTLSSocket#handle_events](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/handle_events.md) を呼び出す必要があります。

```ruby
loop do
  case ssl.connect_nonblock(exception: false)
  when :wait_readable
    udp.wait_readable(ssl.event_timeout)
  when :wait_writable
    udp.wait_writable(ssl.event_timeout)
  else
    break
  end
  ssl.handle_events
end
```

### 例

ループバックアドレスでサーバとクライアントが通信する例です。

```ruby
require 'socket'
require 'openssl'

key = OpenSSL::PKey::RSA.new(2048)
cert = OpenSSL::X509::Certificate.new
cert.subject = cert.issuer = OpenSSL::X509::Name.parse("/CN=localhost")
cert.public_key = key
cert.serial = 1
cert.not_before = Time.now - 60
cert.not_after = Time.now + 3600
cert.sign(key, "SHA256")

server_udp = UDPSocket.new
server_udp.bind("127.0.0.1", 0)
client_udp = UDPSocket.new
client_udp.bind("127.0.0.1", 0)
server_udp.connect("127.0.0.1", client_udp.addr[1])
client_udp.connect("127.0.0.1", server_udp.addr[1])

server_ctx = OpenSSL::SSL::SSLContext.dtls
server_ctx.add_certificate(cert, key)
server = OpenSSL::SSL::DTLSSocket.new(server_udp, server_ctx)
# この例では自己署名証明書を使うので、クライアントは証明書を検証しない
client = OpenSSL::SSL::DTLSSocket.new(client_udp)

thread = Thread.new do
  server.accept
  server.syswrite("pong: " + server.sysread(2048))
end
client.connect
client.syswrite("ping")
p client.sysread(2048) # => "pong: ping"
p client.ssl_version   # => "DTLSv1.2"
thread.join
```

## Class Methods

- [new](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/s/new.md)

## Instance Methods

- [event_timeout](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/event_timeout.md)
- [handle_events](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/handle_events.md)
- [mtu=](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/mtu=3d.md)
- [srtp_profile](../method/OpenSSL=3a=3aSSL=3a=3aDTLSSocket/i/srtp_profile.md)
