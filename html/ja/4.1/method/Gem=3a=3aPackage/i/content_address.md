# Gem::Package#content_address

### def content_address -> String | nil

`.gem` ファイルの名前が主張する content address を、ファイルの内容の SHA-256 ダイジェストと照合したうえで返します。

ファイル名が content address を主張していない場合(`名前-バージョン-プラットフォーム.gem` の形など)や、仕様が content-addressable な gem の条件を満たさない場合、`.gem` ファイルのパスが分からない場合は nil を返します。

- **raise** `Gem::InstallError` -- ファイル名の content address が、ファイルの内容のダイジェストと一致しない場合に発生します。

- **SEE** [Gem::Package#build_content_addressable_file](../../../method/Gem=3a=3aPackage/i/build_content_addressable_file.md), [Gem::Specification#content_address](../../../method/Gem=3a=3aSpecification/i/content_address.md)
