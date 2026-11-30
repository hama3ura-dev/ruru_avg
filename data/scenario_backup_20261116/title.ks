
[cm]

@clearstack
@bg storage ="title.webp" wait=10 wait=false
@wait time = 10

*start

;タイトルBGM
[playbgm storage="maou_bgm_ethnic25.mp3" volume=15 restart=true]

[button x=135 y=290 graphic="title/button_start.png" enterimg="title/button_start2.png"  target="gamestart" keyfocus="1"]
[button x=135 y=390 graphic="title/button_load.png" enterimg="title/button_load2.png" role="load" keyfocus="2"]
[button x=135 y=490 graphic="title/button_cg.png" enterimg="title/button_cg2.png" storage="cg.ks" keyfocus="3"]
[button x=135 y=590 graphic="title/button_config.png" enterimg="title/button_config2.png" role="sleepgame" storage="config.ks" keyfocus="4"]

[s]

*gamestart
[freeimage layer="0"]

;効果音
[seopt volume=80]
[playse storage="cat_like4b.mp3" buf=1]

;一番最初のシナリオファイルへジャンプする
;@jump storage="scene1.ks"
;@jump storage="scene2.ks"
@jump storage="scene3.ks"

;戦闘シーンテスト
;@jump storage="battle2.ks"

