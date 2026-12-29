# RubyVM::ZJIT.induce_breakpoint!

### def RubyVM::ZJIT.induce_breakpoint! -> nil

呼び出し箇所にブレークポイント命令を出力するよう ZJIT に指示します。

ZJIT に認識させるには、呼び出しを `::RubyVM::ZJIT.induce_breakpoint!` とそのまま書く必要があります。
他の書き方はコンパイル時に検出できません。

ZJIT の開発・テスト用のメソッドです。
