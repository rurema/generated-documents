# Process?.warmup

### module_function def warmup    -> true

[RubyVM](../../../class/RubyVM.md)にアプリケーションの起動が終了したこと及び、アプリケーションの最適化に適したタイミングであることを通知します。

アプリケーションがプリフォークモデルでデプロイされる場合は、最初のフォークが行なわれる前に元のプロセスで呼び出しされることが推奨されます。
本メソッドが行う最適化は実装依存であり、将来的に予告なく変更される可能性があります。

CRubyではメジャーGCを実行し以下のことをします：
1. ヒープを圧縮します
2. GCされなかった全ての新世代オブジェクトを古い世代に昇格します
3. 全ての文字列のcoderange([String#valid_encoding?](../../../method/String/i/valid_encoding=3f.md)などで使われる文字列の内容とエンコーディングとの整合性の情報)を事前計算します
4. すべての空のヒープページを解放し、解放したページ数だけ割当可能なページカウンター(heap_allocatable_pages)を増分します
5. 空のmallocページを解放するためにmalloc_trimを呼び出します
6. [error_highlight](../../../library/error_highlight.md)、[did_you_mean](../../../library/did_you_mean.md)、[syntax_suggest](../../../library/syntax_suggest.md) を読み込みます(Ruby 4.1 からこれらは最初のエラー表示時まで遅延して読み込まれるため、フォークする前に読み込んでおくことで子プロセス間でコードを共有できます)
