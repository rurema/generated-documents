# OpenSSL::X509::StoreContext#clear_flags

### def clear_flags(flags = nil)

このコンテキストでの検証に使われるフラグをクリアします。

flags を省略した場合は、設定されているフラグをすべてクリアします。

[OpenSSL::X509::StoreContext#flags=](../../../method/OpenSSL=3a=3aX509=3a=3aStoreContext/i/flags=3d.md) は既存のフラグに OR で追加するだけで置き換えないため、フラグを設定し直したい場合は先にこのメソッドを呼んでクリアしてください。

- **param** `flags` -- クリアするフラグ(整数)。省略した場合はすべてのフラグをクリアします
- **SEE** [OpenSSL::X509::StoreContext#flags=](../../../method/OpenSSL=3a=3aX509=3a=3aStoreContext/i/flags=3d.md)
