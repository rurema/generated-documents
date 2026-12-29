# Class#allocate

### def allocate    -> object

自身のインスタンスを生成して返します。生成したオブジェクトは自身のインスタンスであること以外には何も特性を持ちません。

```ruby title="例"
klass = Class.new do
  def initialize(*args)
    @initialized = true
  end

  def initialized?
    @initialized || false
  end
end

p klass.allocate.initialized? # => false
```

- **raise** `TypeError` -- [Class](../../../class/Class.md) 自身に対して呼び出した場合に発生します。

```ruby title="例: Class 自身に対して呼び出した場合"
Class.allocate  # ~> TypeError
```
