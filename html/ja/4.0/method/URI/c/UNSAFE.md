# URI::UNSAFE

### const UNSAFE -> Regexp

URIとして指定できない文字にマッチする正規表現

```text
/[^\-_.!~*'()a-zA-Z\d;\/?:@&=+$,\[\]]/
```

です。

この定数は obsolete です。警告を有効にして参照すると、警告が出力されます。代わりに `URI::RFC2396_PARSER.regexp[:UNSAFE]` を使ってください。
