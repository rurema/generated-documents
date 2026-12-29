# module RubyVM::ZJIT

ZJIT の制御・情報取得のためのモジュールです。

ZJIT は CRuby に組み込まれたメソッド単位の JIT (Just-in-time compiler) コンパイラで、
Ruby 4.0 で実験的機能として導入され、Ruby 4.1 からは本番環境で利用できます。
多くのベンチマークで [RubyVM::YJIT](../class/RubyVM=3a=3aYJIT.md) より高速ですが、大規模なアプリケーションなど、
ワークロードによっては YJIT のほうが速い場合もあります。

有効化するには以下のいずれかの方法を使います。

- コマンドラインオプション `--zjit`
- [RubyVM::ZJIT.enable](../method/RubyVM=3a=3aZJIT/s/enable.md) による実行時の有効化

YJIT と ZJIT を同時に有効にすることはできません。

このモジュールは、ZJIT が対応していないプラットフォームや、ZJIT を含めずにビルドされた Ruby
(ビルドには Rust 1.85.0 以降が必要です)では定義されません。
このモジュールの内容は処理系の実装に強く依存し、標準ライブラリと比べて API が安定していない
可能性があります。

- **SEE** [RubyVM::YJIT](../class/RubyVM=3a=3aYJIT.md)

## Class Methods

- [enable](../method/RubyVM=3a=3aZJIT/s/enable.md)
- [enabled?](../method/RubyVM=3a=3aZJIT/s/enabled=3f.md)
- [induce_breakpoint!](../method/RubyVM=3a=3aZJIT/s/induce_breakpoint=21.md)
- [induce_compile_failure!](../method/RubyVM=3a=3aZJIT/s/induce_compile_failure=21.md)
- [induce_side_exit!](../method/RubyVM=3a=3aZJIT/s/induce_side_exit=21.md)
- [max_compile_time_ns](../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns.md)
- [max_compile_time_ns=](../method/RubyVM=3a=3aZJIT/s/max_compile_time_ns=3d.md)
- [reset_stats!](../method/RubyVM=3a=3aZJIT/s/reset_stats=21.md)
- [stats](../method/RubyVM=3a=3aZJIT/s/stats.md)
- [stats_enabled?](../method/RubyVM=3a=3aZJIT/s/stats_enabled=3f.md)
- [stats_string](../method/RubyVM=3a=3aZJIT/s/stats_string.md)
- [total_compile_time_ns](../method/RubyVM=3a=3aZJIT/s/total_compile_time_ns.md)
- [trace_exit_locations_enabled?](../method/RubyVM=3a=3aZJIT/s/trace_exit_locations_enabled=3f.md)
