# RubyVM::ZJIT.max_compile_time_ns

### def RubyVM::ZJIT.max_compile_time_ns -> Integer

ZJIT がコンパイルに使ってよい時間の上限をナノ秒単位で返します。

[RubyVM::ZJIT.total_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/total_compile_time_ns.md) がこの値以上になると、ZJIT は新たなコンパイルを止めます。
止まったあとでも、[RubyVM::ZJIT.max_compile_time_ns=](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns=3d.md) で上限を [RubyVM::ZJIT.total_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/total_compile_time_ns.md) より大きい値にするか 0 にすると、コンパイルを再開します。
0 は無制限を表し、デフォルトは 0 です。

この上限は厳密なものではなく、コンパイルを止めている間にも ZJIT がコンパイルすることがあります。
また、上限に達したかどうかはコンパイルが 1 つ終わるごとに判定されるため、上限に達する直前に始まったコンパイルは最後まで実行されます。
JIT のウォームアップの速さを制御し、コンパイルの負荷をより長い時間に分散させるための機能です([feature:22236])。

```ruby title="例"
p RubyVM::ZJIT.max_compile_time_ns # => 0
```

- **SEE** [RubyVM::ZJIT.max_compile_time_ns=](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns=3d.md), [RubyVM::ZJIT.total_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/total_compile_time_ns.md)
