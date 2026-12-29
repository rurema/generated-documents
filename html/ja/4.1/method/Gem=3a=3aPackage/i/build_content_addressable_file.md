# Gem::Package#build_content_addressable_file

### def build_content_addressable_file(skip_validation = false, strict_validation = false) -> String

[Gem::Package#spec=](../../../method/Gem=3a=3aPackage/i/spec=3d.md) で設定した仕様から、内容のダイジェストを名前に含む content-addressable な `.gem` ファイルを書き出し、書き出したファイルの名前を返します。

ファイルはカレントディレクトリに `名前-バージョン-ダイジェスト.gem`(例: `example-1.0-01234567.gem`)の名前で作られます。
Ruby の ABI は [Gem::Specification#required_ruby_version](../../../method/Gem=3a=3aSpecification/i/required_ruby_version.md) から決まり、[Gem::Specification#required_rubygems_version](../../../method/Gem=3a=3aSpecification/i/required_rubygems_version.md) は `>= 4.1.0.a` を満たす条件に書き換えられます。
書き出したファイル名・プラットフォーム・Ruby の ABI を標準出力に表示します。

- **param** `skip_validation` -- 真を指定すると [Gem::Specification#validate](../../../method/Gem=3a=3aSpecification/i/validate.md) を実行しません。

- **param** `strict_validation` -- 真を指定すると、警告も検証エラーとして扱います。

- **raise** `ArgumentError` -- 仕様のプラットフォームが未設定か [Gem::Platform::RUBY](../../../method/Gem=3a=3aPlatform/c/RUBY.md) の場合、`required_ruby_version` が単一の Ruby の ABI を表していない場合、または `required_rubygems_version` が `>= 4.1.0.a` を除外する条件になっている場合に発生します。

- **SEE** [Gem::Package.build](../../../method/Gem=3a=3aPackage/s/build.md), [Gem::Package#content_address](../../../method/Gem=3a=3aPackage/i/content_address.md)
