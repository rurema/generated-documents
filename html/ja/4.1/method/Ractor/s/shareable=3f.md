# Ractor.shareable?

### def Ractor.shareable?(obj) -> bool

obj が shareable である場合、true を返します。

- **param** `obj` -- Shareable であるか判定したいオブジェクトを指定します。

Ruby 4.1 から、[IO](../../../class/IO.md) のインスタンスは freeze されていても shareable ではなく、false を返します。Ruby 4.0 までは、freeze された [IO](../../../class/IO.md) は shareable でした。
