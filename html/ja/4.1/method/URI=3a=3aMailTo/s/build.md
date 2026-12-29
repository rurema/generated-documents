# URI::MailTo.build

### def URI::MailTo.build(ary)     -> URI::MailTo
### def URI::MailTo.build(hash)    -> URI::MailTo

引数で与えられた URI 構成要素から URI::MailTo オブジェクトを生成します。
引数の正当性をチェックします。

- **param** `ary` -- 構成要素を表す配列を与えます。要素は次の順です。
  ```text
        [to, headers]
  ```
           headers は、以下のような文字列か配列で与えます。
  ```text
        "subject=subscribe&cc=addr"
        [["subject", "subscribe"], ["cc", "addr"]]
  ```

- **param** `hash` -- 構成要素をハッシュで与えます。ハッシュのキーは :to, :headers です。ハッシュの値は ary と同様です。

- **raise** `URI::InvalidComponentError` -- 不正な引数に対して発生します。
