# RUBY_TYPED_THREAD_SAFE_FREE

### MACRO RUBY_TYPED_THREAD_SAFE_FREE

`rb_data_type_t` の `flags` に指定するフラグで、`dfree` がスレッドセーフであることを宣言します。
指定すると、GC は任意のスレッド (Ruby のスレッドでないものも含む) で、他の `dfree` の呼び出しや Ruby のコードと並行して `dfree` を呼ぶことがあります。
共有している状態をスレッドセーフでない方法で扱う `dfree` には指定しないでください。構造体とそれだけが所有するメモリを `xfree` するだけの `dfree` はスレッドセーフです。
このフラグは `RUBY_TYPED_FREE_IMMEDIATELY` の指定を兼ねます。
[feature:22067]

- **SEE** [RUBY_TYPED_EMBEDDABLE](../function/RUBY_TYPED_EMBEDDABLE.md)
