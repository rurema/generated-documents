# RubyVM::YJIT.total_compile_time_ns

### def RubyVM::YJIT.total_compile_time_ns -> Integer

YJIT がコンパイルに使った実時間の合計をナノ秒単位で返します。
値は単調に増加します。YJIT が有効でなければ 0 を返します。

```ruby title="例"
RubyVM::YJIT.enable
2000.times { |i| i.to_s }
p RubyVM::YJIT.total_compile_time_ns > 0 # => true
```

- **SEE** [RubyVM::YJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aYJIT/s/max_compile_time_ns.md), [RubyVM::YJIT.max_compile_time_ns=](../../../method/RubyVM=3a=3aYJIT/s/max_compile_time_ns=3d.md), [RubyVM::YJIT.runtime_stats](../../../method/RubyVM=3a=3aYJIT/s/runtime_stats.md)
