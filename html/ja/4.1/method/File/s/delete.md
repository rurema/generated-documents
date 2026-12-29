# File.delete

### def File.delete(*filename, recursive: false, one_file_system: true)    -> Integer
### def File.unlink(*filename, recursive: false, one_file_system: true)    -> Integer

ファイルを削除します。削除したファイルの数を返します。
削除に失敗した場合は例外 [Errno::EXXX](../../../class/Errno=3a=3aEXXX.md) が発生します。

このメソッドは通常ファイルの削除用で、ディレクトリの削除には
[Dir.rmdir](../../../method/Dir/s/rmdir.md) を使います。
`recursive` に true を指定すると、ディレクトリも中身ごと削除します。
`recursive` と `one_file_system` は実験的なもので、予告なく変更される可能性があります。

- **param** `filename` -- ファイル名を表す文字列を指定します。

- **param** `recursive` -- true を指定すると、ディレクトリも中身ごと削除します。

- **param** `one_file_system` -- `recursive` が true の場合に、ディレクトリの中にあるマウントポイントの中身を削除の対象から外すかどうかを指定します。false を指定すると中身も削除します。

- **raise** `Errno::EXXX` -- 失敗した場合に発生します。
- **raise** `ArgumentError` -- `recursive` や `one_file_system` が true か false でない場合に発生します。

```ruby title="例"
IO.write("test.txt", "test")
p File.exist?("test.txt")  # => true
p File.delete("test.txt")   # => 1
p File.exist?("test.txt")  # => false
begin
  File.delete("test.txt")
rescue
  p $!  # => #<Errno::ENOENT: No such file or directory @ unlink_internal - test.txt>
end
```

`recursive` が true の場合、`filename` がディレクトリであれば、その中のファイルやディレクトリをすべて削除してからディレクトリ自身を削除します。
`filename` やディレクトリの中にあるシンボリックリンクは、リンク先をたどらずにリンク自体を削除します。
戻り値は実際に削除したファイルやディレクトリの数ではなく、引数に指定したパスの数です。
ルートディレクトリや、`.`、`..` で終わるパスを指定すると例外が発生します。
途中で例外が発生した場合、それまでに削除したものは削除されたままです。

Windows 以外では、`one_file_system` が true の場合、ディレクトリの中にあるマウントポイントには入りません。
そのため、マウントポイントを含むディレクトリは空にできず、[Errno::ENOTEMPTY](../../../class/Errno=3a=3aENOTEMPTY.md) が発生します。
false を指定するとマウントポイントの中身も削除しますが、マウントポイント自体は削除できないので [Errno::EBUSY](../../../class/Errno=3a=3aEBUSY.md) が発生します。
`filename` 自体がマウントポイントの場合は、`one_file_system` の指定に関わらず、中身を削除したあとに [Errno::EBUSY](../../../class/Errno=3a=3aEBUSY.md) が発生します。
Windows では、ジャンクションなどのマウントポイントが対象になり、`one_file_system` が true の場合は先をたどらずにそれ自体を削除します。

```ruby title="例"
Dir.mkdir("tree/subdir", parents: true)
File.write("tree/subdir/file", "content")
p File.unlink("tree", recursive: true)  # => 1
p Dir.exist?("tree")                    # => false
```

- **SEE** [FileUtils?.rm_r](../../../method/FileUtils/m/rm_r.md)
