# Matrix#vstack

### def vstack(*matrices) -> Matrix

行列 self と matrices を縦に並べた行列を生成します。

Matrix.vstack(self, *matrices) と同じです。

```ruby title="例"
require 'matrix'
x = Matrix[[1, 2], [3, 4]]
y = Matrix[[5, 6], [7, 8]]
p x.vstack(y) # => Matrix[[1, 2], [3, 4], [5, 6], [7, 8]]
```

- **param** `matrices` -- 並べる行列。すべての行列の列数がselfの列数と一致していなければならない
- **raise** `ExceptionForMatrix::ErrDimensionMismatch` -- 列数の異なる行列がある場合に発生します

- **SEE** [Matrix.vstack](../../../method/Matrix/s/vstack.md), [Matrix#hstack](../../../method/Matrix/i/hstack.md)
