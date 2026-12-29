# IO::Buffer::MAP_ALIGNMENT

### const MAP_ALIGNMENT -> Integer

ファイルをマップするときの開始位置のアラインメントをバイト数で表した値です。

[IO::Buffer.map](../../../method/IO=3a=3aBuffer/s/map.md) の `offset` はこの値の倍数である必要があります。
マップする大きさは倍数でなくてもかまいません。

値は環境依存で、Windows ではメモリ確保の粒度、それ以外の環境ではページサイズです。
