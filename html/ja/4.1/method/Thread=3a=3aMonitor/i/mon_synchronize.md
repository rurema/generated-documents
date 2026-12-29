# Thread::Monitor#mon_synchronize

### def synchronize     { ... } -> object
{: since=""}
### def mon_synchronize { ... } -> object
{: since=""}

モニターをロックし、ブロックを実行します。実行後に必ずモニターのロックを解放します。

ブロックの評価値を返り値として返します。

- **SEE** [Thread::Monitor#enter](../../../method/Thread=3a=3aMonitor/i/enter.md)
