# rb_gc_register_address

### void rb_gc_register_address(VALUE *addr)


ポインタ addr が指す変数を GC の対象にします。

`addr` は呼び出した [Ractor](../class/Ractor.md) に登録され、その [Ractor](../class/Ractor.md) の GC だけが格納されたオブジェクトをマークします。
どの [Ractor](../class/Ractor.md) からでも登録できますが、`*addr` に格納できる値は、特別な定数、shareable なオブジェクト、登録した [Ractor](../class/Ractor.md) が所有する unshareable なオブジェクトに限ります。
他の [Ractor](../class/Ractor.md) の unshareable なオブジェクトを格納すると、`addr` が参照したままオブジェクトが解放され、use-after-free になることがあります。
プロセスと同じ寿命のアドレス (static な `VALUE`) は、main [Ractor](../class/Ractor.md) から登録するか、shareable な値だけを格納してください。
登録した [Ractor](../class/Ractor.md) が [Ractor#value](../method/Ractor/i/value.md) で join されると、残りの登録は join した [Ractor](../class/Ractor.md) に移ります。
そうでなければ、その [Ractor](../class/Ractor.md) が回収されたときに main [Ractor](../class/Ractor.md) に移ります。
[feature:22277]
