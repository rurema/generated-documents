# class Ruby::SourceRange < Object

Ruby のソースコード上のある範囲を表すクラスです。

インスタンスは [Proc#source_range](../method/Proc/i/source_range.md)・[Method#source_range](../method/Method/i/source_range.md)・[UnboundMethod#source_range](../method/UnboundMethod/i/source_range.md)・[Thread::Backtrace::Location#source_range](../method/Thread=3a=3aBacktrace=3a=3aLocation/i/source_range.md) から得られます。`Ruby::SourceRange.new` は未定義で、これらのメソッド以外から生成することはできません。ソースパス、(可能なら)絶対パス、開始行、開始のバイト単位の桁、終了行、終了のバイト単位の桁を保持します。

このクラスの主な目的は、`node_id` のような実装の詳細に依存しない形で、`Prism.find` をすべての Ruby 実装で正確に実装できるようにすることです。そのために必要な開始・終了の行と桁、および絶対パスをこのクラスが提供します。

`Prism.find` の利用者は、必要に応じて結果を調整できます。例えば [Ruby::SourceRange#end_line](../method/Ruby=3a=3aSourceRange/i/end_line.md) で触れているようにヒアドキュメントの分だけ範囲を広げたり、[Proc#source_range](../method/Proc/i/source_range.md) の結果に対してブロックが渡されたメソッド呼び出しまで範囲を広げたりといった調整です。

なお、返されるソース範囲は、それだけで評価可能なコード片であるとは限りません。ヒアドキュメントがメソッドの `end` を越えて続くことがあるほか、ブロックの場合は範囲が `{` や `do` から始まるためです。

## Instance Methods

- [absolute_path](../method/Ruby=3a=3aSourceRange/i/absolute_path.md)
- [end_column](../method/Ruby=3a=3aSourceRange/i/end_column.md)
- [end_line](../method/Ruby=3a=3aSourceRange/i/end_line.md)
- [inspect](../method/Ruby=3a=3aSourceRange/i/inspect.md)
- [path](../method/Ruby=3a=3aSourceRange/i/path.md)
- [start_column](../method/Ruby=3a=3aSourceRange/i/start_column.md)
- [start_line](../method/Ruby=3a=3aSourceRange/i/start_line.md)
