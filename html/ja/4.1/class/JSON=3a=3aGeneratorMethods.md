# module JSON::GeneratorMethods

オブジェクトを JSON 形式の文字列に変換する [JSON::GeneratorMethods#to_json](../method/JSON=3a=3aGeneratorMethods/i/to_json.md) を提供するモジュールです。

json ライブラリを require すると [Object](../class/Object.md) に include されるため、
すべてのオブジェクトで to_json が使えるようになります。

Ruby 4.0 まで(json 2.x)は [Array](../class/Array.md) や [Hash](../class/Hash.md) などのクラスごとに
`JSON::Ext::Generator::GeneratorMethods::Array` のようなモジュールが用意され、
それぞれのクラスに include されていました。json 3.0 でこれらのモジュールは削除され、
このモジュールの to_json ひとつにまとめられました。
JSON のデータ型に対応するオブジェクト(nil、true、false、[Integer](../class/Integer.md)、[Float](../class/Float.md)、
[Array](../class/Array.md)、[Hash](../class/Hash.md))の変換は生成器側で型ごとに行われるため、
利用者から見た変換結果は Ruby 4.0 までと変わりません。

## Instance Methods

- [to_json](../method/JSON=3a=3aGeneratorMethods/i/to_json.md)
