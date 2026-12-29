# Symbol#name

### def name -> String

シンボルに対応する文字列を返します。

freeze された文字列を返します。Ruby 4.1 から [Symbol#to_s](../../../method/Symbol/i/to_s.md) の返り値も freeze されており、
同じオブジェクトを返します。

```ruby
p :fred.name         # => "fred"
p :fred.name.frozen? # => true
p :fred.to_s         # => "fred"
p :fred.to_s.frozen? # => true
p :fred.name.equal?(:fred.to_s) # => true
```


- **SEE** [Symbol#to_s](../../../method/Symbol/i/to_s.md)
