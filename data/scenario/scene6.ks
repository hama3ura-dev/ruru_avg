;シーン６ キノコ狩り　マイコノイド幼女との戦闘

*start

[cm]
[clearfix]
[start_keyconfig]

[bg storage="public_bath.png" time="100"]
[wait time="10"]

;メニューボタンの表示
[showmenubutton]

;メッセージウィンドウの設定
[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]

;文字が表示される領域を調整
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]


;メッセージウィンドウの表示
@layopt layer=message0 visible=true

;キャラクターの名前が表示される文字領域
[ptext name="chara_name_area" layer="message0" color="white" size=28 bold=true x=180 y=510]

;上記で定義した領域がキャラクターの名前表示であることを宣言（これがないと#の部分でエラーになります）
[chara_config ptext="chara_name_area"]

;このゲームで登場するキャラクターを宣言
;小猛獣のルル
[chara_new  name="ruru"  storage="chara/ruru/ruru01.png" jname="ルル" width=400 ]
;キャラクターの表情登録
[chara_face name="ruru" face="shyness" storage="chara/ruru/shyness.png"]


;ルル登場
[chara_show  name="ruru" zindex=3 reflect=true time=3000 wait=false]


