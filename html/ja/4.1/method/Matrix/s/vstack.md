# Matrix.vstack

### def Matrix.vstack(x, *matrices) -> Matrix

行列 `x` と `matrices` を縦に並べた行列を生成します。

```ruby title="例"
require 'matrix'
x = Matrix[[1, 2], [3, 4]]
y = Matrix[[5, 6], [7, 8]]
p Matrix.vstack(x, y) # => Matrix[[1, 2], [3, 4], [5, 6], [7, 8]]
```

- **param** `x` -- 並べる行列
- **param** `matrices` -- `x` に続けて並べる行列。すべての行列の列数が一致していなければならない
- **raise** `ExceptionForMatrix::ErrDimensionMismatch` -- 列数の異なる行列がある場合に発生します
- **SEE** [Matrix.hstack](../../../method/Matrix/s/hstack.md), [Matrix#vstack](../../../method/Matrix/i/vstack.md)
