# class Thread::Monitor::ConditionVariable < Object

[Thread::Monitor](../class/Thread=3a=3aMonitor.md) と [MonitorMixin](../class/MonitorMixin.md) のための条件変数クラスです。
[Thread::Monitor#new_cond](../method/Thread=3a=3aMonitor/i/new_cond.md) や [MonitorMixin#new_cond](../method/MonitorMixin/i/new_cond.md) が返します。ユーザが
Thread::Monitor::ConditionVariable.new を直接呼ぶことはありません。

Ruby 4.0 までは [monitor](../library/monitor.md) ライブラリの `MonitorMixin::ConditionVariable` クラスとして提供されていましたが、Ruby 4.1 で組み込みクラスになりました。`MonitorMixin::ConditionVariable` は、[monitor](../library/monitor.md) ライブラリを読み込むと `Thread::Monitor::ConditionVariable` の別名として引き続き使えます。

## Instance Methods

- [broadcast](../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/broadcast.md)
- [signal](../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/signal.md)
- [wait](../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/wait.md)
- [wait_until](../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/wait_until.md)
- [wait_while](../method/Thread=3a=3aMonitor=3a=3aConditionVariable/i/wait_while.md)
