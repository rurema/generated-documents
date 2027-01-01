# Psych.load_file

### def Psych.load_file(filename, **kwargs) -> object

`filename` で指定したファイルを YAML ドキュメントとして
Ruby のオブジェクトに変換します。

[Psych.load](../../../method/Psych/s/load.md) と同様に、デフォルトでは限られたクラスのオブジェクトにしか変換しません。`permitted_classes` などのオプションは [Psych.load](../../../method/Psych/s/load.md) と同じものが指定できます。

ファイルが空の場合は `fallback` オプションで指定した値(デフォルトは nil)を返します。

- **param** `filename` -- ファイル名
- **param** `kwargs` -- [Psych.load](../../../method/Psych/s/load.md) に渡すキーワード引数(`symbolize_names` や `fallback` など)を指定します。
- **raise** `Psych::SyntaxError` -- YAMLドキュメントに文法エラーが発見されたときに発生します
- **raise** `Psych::DisallowedInstanceVariables` -- ファイルの内容が `permitted_classes` に含まれない [String](../../../class/String.md) や [Hash](../../../class/Hash.md) のオブジェクトにインスタンス変数を設定する内容のときに発生します
