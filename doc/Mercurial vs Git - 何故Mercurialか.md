## Mercurial vs Git - 何故Mercurialか

<!-- source: d456273657279616c60267370274964702d2024edb596e5958d456273657279616c63e18b8 -->
<!-- timestamp: 2012-03-16 15:46:49 -->
http://blogs.atlassian.com/2012/02/mercurial-vs-git-why-mercurial/

このブログ記事はGitやMercurial(Hg)のような分散バージョン管理システム(DVCS)
にスイッチするチームにフォーカスをあてた
アトラシアンブログのシリーズである。
このシリーズの別の投稿は
[「Switch&#x0020;to&#x0020;DVCS」タグ](http://blogs.atlassian.com/tag/switch_dvcs/)
で探しだせる。

このゲストブログは、[Steve&#x0020;Losh](http://stevelosh.com/projects/)によるもので、
チームが自分たちの(分散)バージョン管理システムとして Mercurial を
選んでもよい主たる理由にフォーカスをあてている。

Steveの[プロジェクト](http://stevelosh.com/projects/)をチェックアウトすると、
Steveが分散バージョン管理で成してきたクールな仕事が分かるし、
あるいは、Steveの[Bitbucket](http://bitbucket.org/sjl/)アカウントにとんで、
Steveの数あるプロジェクトの一つをforkさせてみてくれ。

前の投稿で、
[
分散バージョン管理システムが集中管理システムよりよい理由](http://blogs.atlassian.com/2012/02/2012/02/version-control-centralized-dvcs/)など、
[バージョン管理システムの歴史と何故バージョン管理システムがよいか](http://blogs.atlassian.com/2012/02/2012/02/version-control-diffs-patches/)について話した。

今日の幅広い用途において、二つのメジャーなバージョン管理システムがある：
[Mercurial(Hg)](http://hg-scm.org/)と[Git](http://git-scm.org/)である。
GitかHgかを選ぶのに多くの理由(と意見)があるが、
この理由を説明するために、当シリーズでは次の二つのブログを投稿する。

### まともなコマンドラインインターフェイス