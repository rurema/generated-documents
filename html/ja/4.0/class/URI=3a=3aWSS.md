# class URI::WSS < URI::WS

WebSocket の wss URI を表すクラスです。

wss URI のデフォルトのポートは 443 で、スキームが `ws:` ではなく `wss:` になる点を除いて、[URI::WS](../class/URI=3a=3aWS.md) と同じです。

```ruby title="例"
require 'uri'
p URI.parse("wss://example.com/chat?a=1") # => #<URI::WSS wss://example.com/chat?a=1>
p URI.parse("wss://example.com/chat?a=1").port # => 443
```

## Constants

- [DEFAULT_PORT](../method/URI=3a=3aWSS/c/DEFAULT_PORT.md)
