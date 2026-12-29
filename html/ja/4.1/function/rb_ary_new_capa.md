# rb_ary_new_capa

### VALUE rb_ary_new_capa(rb_len_t capa)

要素を持たない配列を作成します。
内部のバッファは `capa` 個の要素分を確保します。
配列が最終的にある大きさまで育つと分かっているときは、サイズ変更を繰り返すよりも効率的です。

- **param** `capa` -- 作成する配列の容量です。
- **return** -- 空で、容量が `capa` の新しい配列です。
