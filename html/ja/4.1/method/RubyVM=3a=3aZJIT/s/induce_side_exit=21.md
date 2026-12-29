# RubyVM::ZJIT.induce_side_exit!

### def RubyVM::ZJIT.induce_side_exit! -> nil

呼び出し箇所でコンパイル済みコードからサイドイグジットするよう ZJIT に指示します。

ZJIT に認識させるには、呼び出しを `::RubyVM::ZJIT.induce_side_exit!` とそのまま書く必要があります。
他の書き方はコンパイル時に検出できません。

このメソッド自体は、ZJIT が呼び出しを認識したかどうかに関わらず、実行しても何もしません。
ZJIT の開発・テスト用のメソッドです。
