# Dir.delete

### def Dir.delete(path, parents: false, ignore_non_empty: false)    -> 0
### def Dir.rmdir(path, parents: false, ignore_non_empty: false)     -> 0
### def Dir.unlink(path, parents: false, ignore_non_empty: false)    -> 0

ディレクトリを削除します。ディレクトリは空でなければいけません。ディレクトリの削除に成功すれば 0 を返します。

`parents` と `ignore_non_empty` は実験的なもので、予告なく変更される可能性があります。

- **param** `path` -- ディレクトリのパスを文字列で指定します。

- **param** `parents` -- true を指定すると、`path` を削除したあと、空の親ディレクトリも続けて削除します。

- **param** `ignore_non_empty` -- true を指定すると、`path` や親ディレクトリが空でない場合に例外を発生させず、そこで削除を止めて 0 を返します。`:parents` を指定すると、`path` 自身は削除できなければ例外が発生しますが、親ディレクトリが空でない場合や存在しない場合は例外を発生させず、そこで削除を止めて 0 を返します。`:parents` は `parents` が true の場合にだけ意味があります。

- **raise** `Errno::EXXX` -- 失敗した場合に発生します。
- **raise** `ArgumentError` -- `parents` が true か false でない場合や、`ignore_non_empty` が true、false、`:parents` のいずれでもない場合に発生します。

```ruby title="例"
Dir.delete("/tmp/hoge-jbrYBh.tmp")
```

`parents` が true の場合、`path` を削除したあと、親ディレクトリを `path` に近いほうから順に削除します。
`ignore_non_empty` を指定していなければ、空でない親ディレクトリに達したところで [Errno::ENOTEMPTY](../../../class/Errno=3a=3aENOTEMPTY.md) が発生します。
例外が発生しても、それまでに削除したディレクトリは削除されたままです。
ファイルシステムのルートと、`./foo` のような相対パスの先頭の `.` は削除しません。

```ruby title="例"
Dir.mkdir("foo/bar/baz", parents: true)
p Dir.rmdir("foo/bar/baz", parents: true)  # => 0
p Dir.exist?("foo")                        # => false

Dir.mkdir("foo/bar", parents: true)
p Dir.rmdir("foo", ignore_non_empty: true) # => 0
p Dir.exist?("foo/bar")                    # => true

File.write("foo/file", "")
p Dir.rmdir("foo/bar", parents: true, ignore_non_empty: :parents) # => 0
p Dir.exist?("foo/bar")                    # => false
p Dir.exist?("foo")                        # => true
```

- **SEE** [FileUtils?.rmdir](../../../method/FileUtils/m/rmdir.md)
