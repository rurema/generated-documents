# class Psych::DisallowedInstanceVariables < Psych::Exception

許可されていないクラスのオブジェクトにインスタンス変数を設定しようとしたというエラーを表す例外です。

[Psych.safe_load](../method/Psych/s/safe_load.md) などで、YAML ドキュメントが、キーワード引数 `permitted_classes` に含まれない [String](../class/String.md) や [Hash](../class/Hash.md) のオブジェクトにインスタンス変数を設定する内容のときに発生します。
