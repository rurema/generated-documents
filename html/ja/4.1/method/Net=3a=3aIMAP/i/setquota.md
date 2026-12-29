# Net::IMAP#setquota

### def setquota(quota_root_or_data, limits) -> Net::IMAP::TaggedResponse

SETQUOTA コマンドを送り、指定した quota root に上限を設定します。

quota root はメールボックスの集まりに上限を適用する単位で、その名前はメールボックス名と同じとは限りません。
指定しなかったリソースの上限は破棄されます。

`limits` には次のいずれかを指定します。

- nil: すべてのリソースの上限を破棄します。
- 整数: STORAGE の上限を設定し、ほかのリソースの上限は破棄します。
- ハッシュ: リソース名と上限の組を指定します。シンボルのリソース名の `_` は `-` に変換するので、`:annotation_storage` は ANNOTATION-STORAGE になります。値が nil のリソースは指定しなかったものとみなします。
- 配列: `[[:storage, 1024], [:message, 100]]` や `[:storage, 1024, :message, 100]` のように、リソース名と上限を並べて指定します。

第 1 引数には quota root 名のかわりに [Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) オブジェクトも指定できます。
この場合は quota root 名をそのオブジェクトから取り、そのオブジェクトが持つ上限に `limits` を上書きした内容を設定します。
`limits` はハッシュでなければならず、値に nil を指定したリソースの上限は破棄されます。

詳しくは [RFC:2087] と [RFC:9208] を見てください。
このコマンドは [Net::IMAP#capability](../../../method/Net=3a=3aIMAP/i/capability.md) の返り値を見ることで利用可能かどうか判断できます。

```ruby title="例"
imap.setquota("#user/alice", storage: 1024, message: 100)
quota = imap.getquota("#user/alice").first
# STORAGE の上限はそのままで、MESSAGE の上限を破棄する
imap.setquota(quota, message: nil)
```

- **param** `quota_root_or_data` -- quota root 名(文字列)か [Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) オブジェクト
- **param** `limits` -- 設定する上限(nil、整数、ハッシュ、配列)
- **raise** `Net::IMAP::NoResponseError` -- 指定した quota root がない場合や、権限がない場合に発生します。
- **raise** `TypeError` -- [Net::IMAP::QuotaData](../../../class/Net=3a=3aIMAP=3a=3aQuotaData.md) オブジェクトと一緒にハッシュでない `limits` を指定した場合に発生します。
- **raise** `ArgumentError` -- 配列の要素の形式が正しくない場合に発生します。
- **raise** `Net::IMAP::DataFormatError` -- 上限の値を 0 以上の整数として解釈できない場合に発生します。
