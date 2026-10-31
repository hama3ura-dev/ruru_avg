
[cm]

@clearstack
@bg storage ="title.png" time=100
@wait time = 200

*start 


;サイコロのサンプル
[layopt layer=0 visible=true]
６面ダイスを３個振ります。[p]
[dice roll=6,6,6 output="tf.test" output_array="tf.test_array" ]

[wait time=1000]
ダイスの目の合計は[emb exp="tf.test"]です。[r]
ダイスの目は[emb exp="tf.test_array"]です。[p]

[dice_hide]

６面ダイスを２個と８面ダイスを２個振ります。[p]
[dice roll=6,6,8,8 output="tf.test" output_array="tf.test_array" ]

[wait time=1000]
ダイスの目の合計は[emb exp="tf.test"]です。[r]
ダイスの目は[emb exp="tf.test_array"]です。[p]

[dice_hide]

６面ダイスを３個を結果を指定してふります（全部１）[p]
[dice roll="3d6" result="1,1,1" output="tf.test" output_array="tf.test_array" ]

[wait time=1000]
ダイスの目の合計は[emb exp="tf.test"]です。[r]
ダイスの目は[emb exp="tf.test_array"]です。[p]


;レイヤ1にタイトルロゴをを追加
[layopt layer="1" visible="true"]
[image layer="1" x="100" y="30" storage="title_logo.png"]

[button x=135 y=290 graphic="title/button_start.png" enterimg="title/button_start2.png"  target="gamestart" keyfocus="1"]
[button x=135 y=390 graphic="title/button_load.png" enterimg="title/button_load2.png" role="load" keyfocus="2"]
[button x=135 y=490 graphic="title/button_cg.png" enterimg="title/button_cg2.png" storage="cg.ks" keyfocus="3"]
[button x=135 y=590 graphic="title/button_config.png" enterimg="title/button_config2.png" role="sleepgame" storage="config.ks" keyfocus="4"]


[s]


*gamestart
;一番最初のシナリオファイルへジャンプする
@jump storage="scene1.ks"



