# FileUtils?.copy_entry

### module_function def copy_entry(src, dest, preserve = false, dereference_root = false, remove_destination = false) -> ()

ファイル src を dest にコピーします。

src が普通のファイルでない場合はその種別まで含めて完全にコピーします。
src がディレクトリの場合はその中身を再帰的にコピーします。

- **param** `src` -- コピー元。

- **param** `dest` -- コピー先。

- **param** `preserve` -- preserve が真のときは更新時刻と、可能なら所有ユーザ・所有グループもコピーします。

- **param** `dereference_root` -- dereference_root が真のときは src についてだけシンボリックリンクの指す内容をコピーします。偽の場合はシンボリックリンク自体をコピーします。

- **param** `remove_destination` -- 真を指定すると、コピー先にファイルやシンボリックリンクがある場合は削除してからコピーします。偽の場合、普通のファイルをシンボリックリンクにコピーすると、リンク先のファイルに書き込みます。
