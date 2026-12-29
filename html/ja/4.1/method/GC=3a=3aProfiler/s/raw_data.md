# GC::Profiler.raw_data

### def GC::Profiler.raw_data(limit: nil, since: nil) -> [Hash, ...] | nil

GC のプロファイル情報を GC の発生ごとに [Hash](../../../class/Hash.md) の配列
(:GC_INVOKE_TIME が早いもの順)で返します。[GC::Profiler](../../../class/GC=3a=3aProfiler.md) が有効になっていない場合は nil を返します。

- **param** `limit` -- 返すレコード数の上限を整数で指定します。新しいものから最大この件数を返します。nil の場合は制限しません。
- **param** `since` -- `:GC_SEQUENCE` の値を指定します。`:GC_SEQUENCE` がこの値より大きいレコードだけを返します。時刻ではありません。nil の場合は絞り込みません。
- **raise** `ArgumentError` -- `limit` か `since` に負の整数を指定した場合に発生します。

```text title="例"
GC::Profiler.enable
GC.start
GC::Profiler.raw_data
# => [
  {
     GC_SEQUENCE: 0,
     GC_TIME: 0.0026633840000000186,
     GC_INVOKE_TIME: 0.081058587,
     GC_WALL_TIME: 0.002662668,
     GC_INVOKE_WALL_TIME: 0.60157564,
     GC_PAUSE_TIME: 0.002692845,
     GC_STOP_TIME: 1.182e-06,
     GC_STW_TIME: 0.002691663,
     GC_MARK_WALL_TIME: 0.00249923,
     GC_SWEEP_WALL_TIME: 0.000139292,
     GC_COMPACT_WALL_TIME: 0.0,
     HEAP_USE_SIZE: 891616,
     HEAP_TOTAL_SIZE: 2485456,
     HEAP_TOTAL_OBJECTS: 39368,
     GC_IS_MARKED: true
  },
  # ...
]
```

各項目の意味を以下に示します。

- **`:GC_TIME`**:

  GC の処理時間(秒)

- **`:GC_INVOKE_TIME`**:

  Ruby が起動してから GC が起動するまでに経過した時間(秒)

- **`:HEAP_USE_SIZE`**:

  ヒープ内での使用サイズ(バイト)

- **`:HEAP_TOTAL_SIZE`**:

  ヒープ全体のサイズ(バイト)

- **`:HEAP_TOTAL_OBJECTS`**:

  ヒープ内に存在するオブジェクトの個数

- **`:GC_IS_MARKED`**:

  GC がマークフェイズかどうか

Ruby 4.1 では以下のキーが追加されました。`WALL` を含むキーと `:GC_PAUSE_TIME`・`:GC_STOP_TIME`・`:GC_STW_TIME` は、CPU 時間ではなく実時間です。

- **`:GC_SEQUENCE`**:

  プロファイルレコードごとの通し番号。GC のたびに増えます

- **`:GC_WALL_TIME`**:

  `:GC_TIME` に対応する GC の処理時間(秒)

- **`:GC_INVOKE_WALL_TIME`**:

  Ruby が起動してから GC が起動するまでに経過した時間(秒)

- **`:GC_PAUSE_TIME`**:

  この GC によってプログラムの実行が止まっていた時間(秒)。`:GC_STOP_TIME` と `:GC_STW_TIME` の和です

- **`:GC_STOP_TIME`**:

  他の [Ractor](../../../class/Ractor.md) を停止させるのにかかった時間(秒)

- **`:GC_STW_TIME`**:

  他の [Ractor](../../../class/Ractor.md) が停止してから GC を抜けるまでの時間(秒)

- **`:GC_MARK_WALL_TIME`**:

  マークにかかった時間(秒)

- **`:GC_SWEEP_WALL_TIME`**:

  スイープにかかった時間(秒)。コンパクションの時間は含みません

- **`:GC_COMPACT_WALL_TIME`**:

  コンパクションにかかった時間(秒)。コンパクションをしなかった場合は 0.0 です

また、GC_PROFILE_MORE_DETAIL を有効にして Ruby をビルドした場合、以下のキーも参照できます。

- :GC_MARK_TIME
- :GC_SWEEP_TIME
- :ALLOCATE_INCREASE
- :ALLOCATE_LIMIT
- :HEAP_USE_SLOTS
- :HEAP_LIVE_OBJECTS
- :HEAP_FREE_OBJECTS
- :HAVE_FINALIZE

- **SEE** [GC::Profiler.report](../../../method/GC=3a=3aProfiler/s/report.md), [GC::Profiler.result](../../../method/GC=3a=3aProfiler/s/result.md), [GC::Profiler.configure](../../../method/GC=3a=3aProfiler/s/configure.md)
