# Net::IMAP::ResponseTooLargeError#literal_size

### def literal_size -> Integer | nil

リテラルを読む前に上限を超えると分かったときは、そのリテラルの大きさ(バイト数)を返します。

それ以外のときは nil を返します。
ただし、Ruby 4.0.6 以降に付属する net-imap 0.6.4 から 0.6.8 までは、不具合により nil ではなく false を返します。
