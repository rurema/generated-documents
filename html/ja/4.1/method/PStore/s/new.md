# PStore.new

### def PStore.new(file, thread_safe = false, ultra_safe: false, follow_symlink: true) -> PStore
### def PStore.new(file, thread_safe: false, ultra_safe: false, follow_symlink: true) -> PStore

ファイル名 file に対してデータベースを読み書きします。

データベースを更新するときにバックアップファイルが作成されるため、
file のあるディレクトリは書き込み可能である必要があります。
データベースの更新が成功すると、バックアップファイルは削除されます。バックアップファイル名はファイル名に ".tmp" および ".new" を付けたものです。

- **param** `file` -- データベースファイル名。

- **param** `thread_safe` -- 真を指定すると [Thread::Mutex](../../../class/Thread=3a=3aMutex.md) を用いてスレッドセーフになります。
                   デフォルトは偽です。
                   第 2 引数としても、キーワード引数としても指定できます。

- **param** `ultra_safe` -- 真を指定すると、[PStore#ultra_safe=](../../../method/PStore/i/ultra_safe=3d.md) に真を設定した場合と同じ状態になります。
                   デフォルトは偽です。

- **param** `follow_symlink` -- 偽を指定すると、データベースファイル自体がシンボリックリンクである場合に、
                   シンボリックリンクをたどらず、[PStore#transaction](../../../method/PStore/i/transaction.md) でファイルを開くときに
                   [Errno::ELOOP](../../../class/Errno=3a=3aELOOP.md) などの例外が発生します。
                   データベースファイルのあるディレクトリまでのパスに含まれるシンボリックリンクには影響しません。
                   [File::Constants::NOFOLLOW](../../../method/File=3a=3aConstants/c/NOFOLLOW.md) が定義されていないプラットフォームでは効果がありません。
                   デフォルトは真です。
