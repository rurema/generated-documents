# URI.join

### def URI.join(uri_str, *path)    -> object

文字列 uri_str と path ... を URI として連結して得られる
URI オブジェクトを返します。

[rfc:2396] の Section 5.2 の仕様に従って連結します。
以下と等価です

```text
require 'uri'
URI.parse(uri_str) + path + ...
```

- **param** `uri_str` -- URI 文字列

- **param** `path` -- 後ろに連結する文字列

- **raise** `URI::InvalidComponentError` -- 各要素が適合しない場合に発生します。

- **raise** `URI::InvalidURIError` -- パースに失敗した場合に発生します。

- **raise** `URI::BadURIError` -- `uri_str` と `path` の先頭がどちらも相対 URI の場合に発生します。

```text title="例"
require 'uri'
p URI.join('http://www.ruby-lang.org/', '/ja/man-1.6/')
=> #<URI::HTTP http://www.ruby-lang.org/ja/man-1.6/>
```
