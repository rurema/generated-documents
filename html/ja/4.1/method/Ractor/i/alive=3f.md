# Ractor#alive?

### def alive? -> bool

self がまだ終了していなければ true を返します。

正常に終了した場合も、捕捉されなかった例外で終了した場合も、実行を終えた後は false を返します。

```ruby title="例"
r = Ractor.new { Ractor.receive }
p r.alive? # => true
r << :done
r.join
p r.alive? # => false
```

- **SEE** [Ractor#join](../../../method/Ractor/i/join.md), [Ractor#value](../../../method/Ractor/i/value.md)
