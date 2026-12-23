## [訳] Code Golf ｜ Bob Ross' The Joy of ASCII Art

<!-- source: b58e8a3bd50234f646560274f6c66602c70224f6260225f63737720245865602a4f69702f66602143534949402142747 -->
<!-- timestamp: 2007-04-10 13:51:53 -->
* [Code&#x0020;Golf&#x0020;|&#x0020;Bob&#x0020;Ross'&#x0020;The&#x0020;Joy&#x0020;of&#x0020;ASCII&#x0020;Art](http://codegolf.com/bob-ross-the-joy-of-ascii-art)

めんどいので、要約のみ：

* 標準入力から 『(桁位置)□(行位置)□(ASCIIコード)』という行形式で指示の入力が与えられるので、80桁×40行の枠内で出力する。
* 桁位置・行位置は 0 から始まる。
* 空のマスは空白文字(0x20)で。ただし、行末の空白は取り除く。
  (葉山注：明示されていないが、空行は構わないようだ)

入力例：

```
1 0 65
2 1 66
1 1 67
0 1 68
```

これに対する出力例：

```
 A
DCB
```

* [Run&#x0020;1&#x0020;-&#x0020;YOU!](http://codegolf.com/competition/run/24/1)
* [Run&#x0020;2&#x0020;-&#x0020;Big&#x0020;Bunny.](http://codegolf.com/competition/run/24/2)
* [Run&#x0020;3&#x0020;-&#x0020;Small&#x0020;Bunny.](http://codegolf.com/competition/run/24/3)
* [Run&#x0020;4&#x0020;-&#x0020;Castle.](http://codegolf.com/competition/run/24/4)
* [Run&#x0020;5&#x0020;-&#x0020;Skull.](http://codegolf.com/competition/run/24/5)
* [Run&#x0020;6&#x0020;-&#x0020;Tux.](http://codegolf.com/competition/run/24/6)
* [Run&#x0020;7&#x0020;-&#x0020;Planet.](http://codegolf.com/competition/run/24/7)
* [Run&#x0020;8&#x0020;-&#x0020;Who&#x0020;you&#x0020;gonna&#x0020;call?](http://codegolf.com/competition/run/24/8)