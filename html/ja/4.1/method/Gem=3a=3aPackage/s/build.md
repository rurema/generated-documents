# Gem::Package.build

### def Gem::Package.build(spec, skip_validation = false, strict_validation = false, file_name = nil, content_addressable: false) -> String
{: since="2.0.0"}

`spec` から `.gem` ファイルを作り、作ったファイルの名前を返します。

ファイルはカレントディレクトリに作られ、`Successfully built RubyGem` から始まるメッセージを出力します。
ファイル名は `file_name` を指定した場合はそれに、そうでない場合は [Gem::Specification#file_name](../../../method/Gem=3a=3aSpecification/i/file_name.md) になります。
`content_addressable` に真を指定した場合は、ファイル名は `.gem` ファイルの内容の SHA-256 ダイジェストの先頭 8 文字を使った `名前-バージョン-ダイジェスト.gem`(例: `example-1.0-01234567.gem`)になります。

content-addressable な `.gem` ファイルを作るには、`spec` が次の条件を満たす必要があります。

* [Gem::Specification#platform](../../../method/Gem=3a=3aSpecification/i/platform.md) が [Gem::Platform::RUBY](../../../method/Gem=3a=3aPlatform/c/RUBY.md) 以外のプラットフォームである。
* [Gem::Specification#required_ruby_version](../../../method/Gem=3a=3aSpecification/i/required_ruby_version.md) が `~> X.Y.0` の形式の単一の条件で、単一の Ruby の ABI を表している。

また、content-addressable な gem をインストールできるのは RubyGems 4.1 以降なので、`spec` の [Gem::Specification#required_rubygems_version](../../../method/Gem=3a=3aSpecification/i/required_rubygems_version.md) は `>= 4.1.0.a` を満たす条件に書き換えられます。

- **param** `spec` -- `.gem` ファイルに書き込む [Gem::Specification](../../../class/Gem=3a=3aSpecification.md) を指定します。

- **param** `skip_validation` -- 真を指定すると [Gem::Specification#validate](../../../method/Gem=3a=3aSpecification/i/validate.md) を実行しません。

- **param** `strict_validation` -- 真を指定すると、警告も検証エラーとして扱います。

- **param** `file_name` -- 作る `.gem` ファイルの名前を指定します。
`content_addressable` と同時には指定できません。

- **param** `content_addressable` -- 真を指定すると、内容から求めたダイジェストを名前に含む content-addressable な `.gem` ファイルを作ります。デフォルトは偽です。

- **raise** `ArgumentError` -- `skip_validation` と `strict_validation` がともに真の場合に発生します。

- **raise** `ArgumentError` -- `content_addressable` が真のときに、`file_name` を同時に指定した場合に発生します。

- **raise** `ArgumentError` -- `content_addressable` が真のときに、`spec` が上記の条件を満たさない場合、または `required_rubygems_version` が `>= 4.1.0.a` を除外する条件になっている場合に発生します。

- **SEE** [Gem::Package#build](../../../method/Gem=3a=3aPackage/i/build.md), [Gem::Package#build_content_addressable_file](../../../method/Gem=3a=3aPackage/i/build_content_addressable_file.md)
