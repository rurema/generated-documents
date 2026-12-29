# RDoc::Context::Section#comment

### def comment -> RDoc::Comment | nil

section の全てのコメントを 1 つの `RDoc::Comment` オブジェクトにまとめて返します。コメントが無い場合は nil を返します。

返されるオブジェクトの `RDoc::Comment#text` は空文字列で、内容は `RDoc::Comment#parse` で得られる `RDoc::Markup::Document` に保持されます。
