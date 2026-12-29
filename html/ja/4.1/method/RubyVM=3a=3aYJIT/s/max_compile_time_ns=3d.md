# RubyVM::YJIT.max_compile_time_ns=

### def RubyVM::YJIT.max_compile_time_ns=(ns)

YJIT がコンパイルに使ってよい時間の上限をナノ秒単位で設定します。
意味は [RubyVM::YJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aYJIT/s/max_compile_time_ns.md) を参照してください。
0 を指定すると無制限になります。

[RubyVM::YJIT.enable](../../../method/RubyVM=3a=3aYJIT/s/enable.md) やコマンドラインオプション `--yjit` で YJIT を有効にしてから使います。

- **param** `ns` -- 上限(ナノ秒)。Integer 以外は Integer に変換されます(`1.5` は `1` になります)。負の値は渡さないでください(符号なし整数として扱われ、非常に大きな値になります)。
- **return** -- 設定した値を返します。
- **raise** `TypeError` -- `ns` に文字列など Integer に変換できないものを指定した場合に発生します。

```ruby title="例"
RubyVM::YJIT.enable
RubyVM::YJIT.max_compile_time_ns = 10
p RubyVM::YJIT.max_compile_time_ns # => 10
```

- **SEE** [RubyVM::YJIT.max_compile_time_ns](../../../method/RubyVM=3a=3aYJIT/s/max_compile_time_ns.md), [RubyVM::YJIT.total_compile_time_ns](../../../method/RubyVM=3a=3aYJIT/s/total_compile_time_ns.md)
