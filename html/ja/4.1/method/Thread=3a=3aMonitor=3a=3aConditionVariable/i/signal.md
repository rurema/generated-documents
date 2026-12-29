# Thread::Monitor::ConditionVariable#signal

### def signal -> ()
{: since=""}

その条件変数で待っているスレッドがあれば実行を再開させます。

複数のスレッドが待っている場合には1つのスレッドのみ実行を再開します。

- **SEE** [Thread::Monitor::ConditionVariable#broadcast](../../../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/broadcast.md)
