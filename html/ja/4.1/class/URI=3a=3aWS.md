# class URI::WS < URI::Generic

WebSocket の ws URI を表すクラスです。

ws URI の構文は [RFC:6455] の Section 3 で定義されています。

なお、Ruby の URI ライブラリでは、ws URI にユーザー名とパスワードを含めることができます。これは RFC では認められていませんが、MS04-004 のセキュリティ更新より前の Internet Explorer 5 と 6 でサポートされていました。

## Class Methods

- [build](../method/URI=3a=3aWS/s/build.md)

## Instance Methods

- [request_uri](../method/URI=3a=3aWS/i/request_uri.md)

## Constants

- [COMPONENT](../method/URI=3a=3aWS/c/COMPONENT.md)
- [DEFAULT_PORT](../method/URI=3a=3aWS/c/DEFAULT_PORT.md)
