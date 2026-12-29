# DATA_PTR

### void * DATA_PTR(VALUE dta)

`dta` から、それがラップしているポインタを取り出します。
`RTYPEDDATA_DATA` と同じです。
`struct RData` は非推奨です。`TypedData` の API を使ってください。
[feature:21768]
