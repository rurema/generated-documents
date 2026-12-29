# Dir.mkdir

### def Dir.mkdir(path, mode = 0777, perm: mode, parents: false)    -> 0

path で指定された新しいディレクトリを作ります。パーミッションは
mode で指定された値に umask をかけた値 (mode & ~umask) になります。
[man:mkdir(2)] も参照して下さい。
ディレクトリの作成に成功すれば 0 を返します。

`parents` は実験的なもので、予告なく変更される可能性があります。

- **param** `path` -- ディレクトリのパスを文字列で指定します。

- **param** `mode` -- ディレクトリのモードを整数で与えます。

- **param** `perm` -- `mode` と同じ意味のキーワード引数です。両方を指定した場合は `perm` が優先されます。

- **param** `parents` -- true を指定すると、存在しない親ディレクトリも作成します。また、`path` がすでにディレクトリとして存在していても例外を発生させず 0 を返します。

- **raise** `Errno::EXXX` -- ディレクトリの作成に失敗した場合に発生します。
- **raise** `ArgumentError` -- `parents` が true か false でない場合に発生します。

```ruby title="例"
p File.umask                                  # => 2
Dir.mkdir('t', 0666)
p "%#o" % (07777 & File.stat('t').mode)  # => "0664"
```

`parents` が true の場合、`mode` や `perm` は最後のディレクトリにだけ適用されます。
作成される親ディレクトリのパーミッションは 0777 に umask をかけた値になります。
すでに存在するディレクトリのパーミッションは変更しません。
`path` がディレクトリ以外のファイルとして存在する場合は [Errno::EEXIST](../../../class/Errno=3a=3aEEXIST.md) が、
`path` の途中の要素がディレクトリ以外のファイルである場合は [Errno::ENOTDIR](../../../class/Errno=3a=3aENOTDIR.md) が発生します。

```ruby title="例"
File.umask(0022)
p Dir.mkdir("a/b/c", 0700, parents: true)  # => 0
p Dir.mkdir("a/b/c", parents: true)        # => 0
p "%o" % File.stat("a").mode               # => "40755"
p "%o" % File.stat("a/b/c").mode           # => "40700"
```

- **SEE** [FileUtils?.makedirs](../../../method/FileUtils/m/makedirs.md)
