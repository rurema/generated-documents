# Symbol#id2name

### def id2name -> String
### def to_s -> String

シンボルに対応する文字列を返します。

逆に、文字列に対応するシンボルを得るには
[String#intern](../../../method/String/i/intern.md) を使います。

```ruby
p :foo.id2name  # => "foo"
p :foo.id2name.intern == :foo  # => true
```

Ruby 4.1 から、返り値の文字列は freeze されています。
毎回同じオブジェクトが返され、[Symbol#name](../../../method/Symbol/i/name.md) の返り値と同一のオブジェクトです。
破壊的に変更しようとすると [FrozenError](../../../class/FrozenError.md) が発生します。
変更可能な文字列が必要なときは、`dup` や `+` で複製してください。

```ruby
s = :foo.to_s
p s.frozen?           # => true
p s.equal?(:foo.to_s) # => true
p s.equal?(:foo.name) # => true
p s.dup.frozen?       # => false
s << "bar"            # ~> FrozenError
```


- **SEE** [String#intern](../../../method/String/i/intern.md)
- **SEE** [Symbol#name](../../../method/Symbol/i/name.md)
