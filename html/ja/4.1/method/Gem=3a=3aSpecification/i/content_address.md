# Gem::Specification#content_address

### def content_address -> String | nil

この gem の content address(gem ファイルの内容の SHA-256 ダイジェストの先頭部分)を返します。

content-addressable な gem では、ファイル名やインストール先の名前でプラットフォームの代わりに使われます(例: `example-1.0-78be552b` の `78be552b`)。
content-addressable でない gem では nil を返します。
content address は小文字の 16 進数 8 文字以上 64 文字以下の文字列です。

- **SEE** [Gem::Specification#content_address=](../../../method/Gem=3a=3aSpecification/i/content_address=3d.md), [Gem::Package.build](../../../method/Gem=3a=3aPackage/s/build.md)
