# RubyVM::ZJIT.max_compile_time_ns=

### def RubyVM::ZJIT.max_compile_time_ns=(ns)

ZJIT がコンパイルに使ってよい時間の上限をナノ秒単位で設定します。

意味は [RubyVM::ZJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns.md) を参照してください。
0 は無制限を表します。

- **param** `ns` -- 上限(ナノ秒)。[Integer](../../../class/Integer.md) 以外は [Integer](../../../class/Integer.md) に変換されます(`1.5` は `1` になります)。負の値は渡さないでください(符号なし整数として扱われ、非常に大きな値になります)。
- **raise** `TypeError` -- `ns` に文字列など [Integer](../../../class/Integer.md) に変換できないものを指定した場合に発生します。

```ruby title="例"
RubyVM::ZJIT.max_compile_time_ns = 10
p RubyVM::ZJIT.max_compile_time_ns # => 10
```

- **SEE** [RubyVM::ZJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns.md), [RubyVM::ZJIT.total_compile_time_ns](../../../method/RubyVM=3a=3aZJIT/s/total_compile_time_ns.md)
