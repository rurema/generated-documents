# JSON?.load_file!

### module_function def load_file!(filespec, **options) -> object

filespec で指定した JSON 形式のファイルを Ruby オブジェクトとしてロードして返します。

オプションはキーワード引数で指定します。

- **param** `filespec` -- ファイル名を指定します。

- **param** `options` -- オプションをキーワード引数で指定します。指定可能なオプションは [JSON?.parse!](../../../method/JSON/m/parse=21.md) と同様です。

- **raise** `ArgumentError` -- オプションのハッシュを位置引数で渡した場合や、未知のキーワードを指定した場合に発生します。

- **SEE** [JSON?.parse!](../../../method/JSON/m/parse=21.md)
