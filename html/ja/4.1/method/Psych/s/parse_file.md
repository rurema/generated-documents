# Psych.parse_file

### def Psych.parse_file(filename, fallback: false) -> Psych::Nodes::Document

`filename` で指定したファイルをパースして YAML の AST を返します。

ファイルが空の場合は `fallback` で指定した値を返します。

- **param** `filename` -- パースするファイルの名前
- **param** `fallback` -- ファイルが空の場合の戻り値を指定します。デフォルトは false です。
- **raise** `Psych::SyntaxError` -- YAMLドキュメントに文法エラーが発見されたときに発生します
