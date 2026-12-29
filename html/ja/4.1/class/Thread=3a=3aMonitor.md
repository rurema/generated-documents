# class Thread::Monitor < Object

スレッドの同期機構としてのモニター機能を提供するクラスです。
また同じスレッドから何度も lock できる Mutex としての機能も提供します。

Ruby 4.0 までは [monitor](../library/monitor.md) ライブラリの `Monitor` クラスとして提供されていましたが、Ruby 4.1 で組み込みクラスになりました。`Monitor` は `Thread::Monitor` の別名として引き続き使えます。

[MonitorMixin](../class/MonitorMixin.md) と、`mon_enter` のような `mon_` の付いた別名メソッドは、引き続き [monitor](../library/monitor.md) ライブラリで定義されています(RubyGems が読み込むため、通常は `require` しなくても使えます)。

### 例

```ruby title="消費者、生産者問題の例"
buf = []
mon = Thread::Monitor.new
empty_cond = mon.new_cond

# consumer
Thread.start do
  loop do
    mon.synchronize do
      empty_cond.wait_while { buf.empty? }
      print buf.shift
    end
  end
end

# producer
while line = ARGF.gets
  mon.synchronize do
    buf.push(line)
    empty_cond.signal
  end
end
```

2回ロックしてもデッドロックにならない例です。

```ruby title="デッドロックにならない例"
mon = Thread::Monitor.new
mon.synchronize {
  mon.synchronize {
  }
}
```

[Thread::Mutex](../class/Thread=3a=3aMutex.md) ではデッドロックになります。

```ruby title="Mutex でデッドロックになる例"
mx = Mutex.new
mx.synchronize {
  mx.synchronize {
  }
}
# => deadlock; recursive locking (ThreadError)
```

## Class Methods

- [new](../method/Thread=3a=3aMonitor/s/new.md)

## Instance Methods

- [enter](../method/Thread=3a=3aMonitor/i/enter.md)
- [mon_enter](../method/Thread=3a=3aMonitor/i/mon_enter.md)
- [exit](../method/Thread=3a=3aMonitor/i/exit.md)
- [mon_exit](../method/Thread=3a=3aMonitor/i/mon_exit.md)
- [mon_check_owner](../method/Thread=3a=3aMonitor/i/mon_check_owner.md)
- [mon_locked?](../method/Thread=3a=3aMonitor/i/mon_locked=3f.md)
- [mon_owned?](../method/Thread=3a=3aMonitor/i/mon_owned=3f.md)
- [mon_synchronize](../method/Thread=3a=3aMonitor/i/mon_synchronize.md)
- [synchronize](../method/Thread=3a=3aMonitor/i/synchronize.md)
- [mon_try_enter](../method/Thread=3a=3aMonitor/i/mon_try_enter.md)
- [try_enter](../method/Thread=3a=3aMonitor/i/try_enter.md)
- [try_mon_enter](../method/Thread=3a=3aMonitor/i/try_mon_enter.md)
- [new_cond](../method/Thread=3a=3aMonitor/i/new_cond.md)
- [wait_for_cond](../method/Thread=3a=3aMonitor/i/wait_for_cond.md)
