# RubyVM::ZJIT.total_compile_time_ns

### def RubyVM::ZJIT.total_compile_time_ns -> Integer

ZJIT がコンパイルに使った実時間の合計をナノ秒単位で返します。

値は単調に増加します。ZJIT が有効でなければ 0 を返します。

```ruby title="例"
# ruby --zjit で実行した場合
def add_one(x) = x + 1
100.times { add_one(1) }
p RubyVM::ZJIT.total_compile_time_ns > 0 # => true
```

- **SEE** [RubyVM::ZJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns.md), [RubyVM::ZJIT.max_compile_time_ns=](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns=3d.md), [RubyVM::ZJIT.stats](../../../method/RubyVM=3a=3aZJIT/s/stats.md)
