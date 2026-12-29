# rb_mod_descendants

### VALUE rb_mod_descendants(VALUE mod)

[Module#ancestors](../method/Module/i/ancestors.md) に `mod` を含むクラスやモジュールの配列を返します。
`mod` 自身と特異クラスは含まれません。
[Module#descendants](../method/Module/i/descendants.md) と同じです。
[feature:9779]

- **SEE** [rb_mod_ancestors](../function/rb_mod_ancestors.md)
