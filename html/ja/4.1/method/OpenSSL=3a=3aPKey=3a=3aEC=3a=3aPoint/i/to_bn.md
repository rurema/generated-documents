# OpenSSL::PKey::EC::Point#to_bn

### def to_bn(conversion_form = group.point_conversion_form) -> OpenSSL::BN

点を整数に変換します。

- **param** `conversion_form` -- 点の変換方式を `:compressed`、`:uncompressed`、`:hybrid` のいずれかのシンボルで指定します。省略すると群の [OpenSSL::PKey::EC::Group#point_conversion_form](../../../method/OpenSSL=3a=3aPKey=3a=3aEC=3a=3aGroup/i/point_conversion_form.md) の値を使います
- **raise** `OpenSSL::PKey::EC::Point::Error` -- 変換に失敗した場合に発生します
