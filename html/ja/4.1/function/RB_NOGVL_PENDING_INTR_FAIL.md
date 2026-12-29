# RB_NOGVL_PENDING_INTR_FAIL

### int RB_NOGVL_PENDING_INTR_FAIL

[rb_nogvl](../function/rb_nogvl.md) の `flags` に指定するフラグです。
現在のスレッドに保留中の割り込みがあるとき、[Thread.handle_interrupt](../method/Thread/s/handle_interrupt.md) でマスクされた割り込みも含めて、ブロッキング領域に入らず、`func` も呼ばずに `0` を返します。
`errno` は [RB_NOGVL_INTR_FAIL](../function/RB_NOGVL_INTR_FAIL.md) による既存のスキップ時と同じく、`func` が呼ばれていないため `0` です。
