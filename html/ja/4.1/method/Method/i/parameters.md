# Method#parameters

### def parameters -> [object]

Method オブジェクトの引数の情報を返します。

Method オブジェクトが引数を取らなければ空の配列を返します。引数を取る場合は、配列の配列を返し、各配列の要素は引数の種類に応じた以下のような Symbol と、仮引数の名前を表す Symbol の 2 要素です。
組み込みのメソッドでは、仮引数の名前が取れません。

- **`:req`**:
  必須の引数
- **`:opt`**:
  デフォルト値が指定されたオプショナルな引数
- **`:rest`**:
  * で指定された残りすべての引数
- **`:keyreq`**:
  必須のキーワード引数
- **`:key`**:
  デフォルト値が指定されたオプショナルなキーワード引数
- **`:keyrest`**:
  ** で指定された残りのキーワード引数
- **`:block`**:
  & で指定されたブロック引数
- **`:noblock`**:
  `&nil` で指定された、ブロックを受け付けないという宣言

  ```ruby title="例"
  m = Class.new{define_method(:m){|x, y=42, *other, k_x:, k_y: 42, **k_other, &b|}}.instance_method(:m)
  p m.parameters # => [[:req, :x], [:opt, :y], [:rest, :other], [:keyreq, :k_x], [:key, :k_y], [:keyrest, :k_other], [:block, :b]]
  p File.method(:symlink).parameters # => [[:req], [:req]]
  ```

  ```ruby invalid title="例: ブロックを受け付けないメソッド"
  def foo(&nil); end
  p method(:foo).parameters # => [[:noblock]]
  ```

- **SEE** [Proc#parameters](../../../method/Proc/i/parameters.md)
