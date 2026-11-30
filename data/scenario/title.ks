
[cm]

@clearstack
@bg storage ="title.webp" wait=10 wait=false
@wait time = 10

;音の状態を反映（sf.sound_on が未設定＝初回起動時は無音）
[if exp="sf.sound_on==true"]
[bgmopt volume=100]
[seopt volume=100]
[else]
[bgmopt volume=0]
[seopt volume=0]
[endif]

*start

;タイトルBGM
[playbgm storage="maou_bgm_ethnic25.mp3" volume=15 restart=true]

*menu
[cm]

[button x=135 y=290 graphic="title/button_start.png" enterimg="title/button_start2.png"  target="gamestart" keyfocus="1"]
[button x=135 y=390 graphic="title/button_load.png" enterimg="title/button_load2.png" role="load" keyfocus="2"]
;[button x=135 y=490 graphic="title/button_cg.png" enterimg="title/button_cg2.png" storage="cg.ks" keyfocus="3"]
;[button x=135 y=590 graphic="title/button_config.png" enterimg="title/button_config2.png" role="sleepgame" storage="config.ks" keyfocus="4"]

;右上のスピーカーボタン（音あり／音なしの切り替え）
[if exp="sf.sound_on==true"]
[button x=1180 y=20 graphic="button/sound_on.png" enterimg="button/sound_on2.png" target="*sound_off"]
[else]
[button x=1180 y=20 graphic="button/sound_off.png" enterimg="button/sound_off2.png" target="*sound_on"]
[endif]

[s]

;音ありにする
*sound_on
[eval exp="sf.sound_on=true"]
[bgmopt volume=100]
[seopt volume=100]
;クリック後に再生し直す（ブラウザの自動再生ブロック対策）
[playbgm storage="maou_bgm_ethnic25.mp3" volume=15]
[jump target="*menu"]

;音なしにする
*sound_off
[eval exp="sf.sound_on=false"]
[bgmopt volume=0]
[seopt volume=0]
[jump target="*menu"]

*gamestart
[freeimage layer="0"]

;効果音（[seopt]で全体音量を上書きしないよう、volumeはplayseで指定）
[playse storage="cat_like4b.mp3" buf=1 volume=70]

;一番最初のシナリオファイルへジャンプする
@jump storage="scene1.ks"

