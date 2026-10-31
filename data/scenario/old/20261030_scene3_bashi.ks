;シーン3　油壷亭　公衆浴場

*start

[cm  ]
[clearfix]
[start_keyconfig]

[bg storage="public_bath.png" time="100"]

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
[chara_face name="akane" face="shyness" storage="chara/ruru/shyness.png"]
[chara_face name="akane" face="doki" storage="chara/ruru/doki.png"]
[chara_face name="akane" face="happy" storage="chara/ruru/happy.png"]

;少女好きなゴブリン　ゴブロリン
[chara_new  name="goblin" storage="chara/goblin/normal.png" jname="ゴブロリン"  ]
;キャラクターの表情登録
[chara_face name="akane" face="shyness" storage="chara/goblin/shyness.png"]
[chara_face name="akane" face="doki" storage="chara/goblin/doki.png"]
[chara_face name="akane" face="happy" storage="chara/goblin/happy.png"]


;キャラクター登場
[chara_show  name="ruru" zindex=3 reflect=true time=3000 wait=false]
[chara_move  name="ruru" left="+=400" wait=false]
[chara_move  name="ruru" left="-=200" anim=true effect="jswing" time=1000 wait=false]

#
冒険者の宿 油壺亭の共同風呂までやってきた[p]

#ルル
思ったよりも広いお風呂だね[p]

#
また早い時間なのか、お風呂場にはルルしかいなかった[p]



#あかね
じゃあ、次に場面を移動してみるね[p]
廊下に移動するよ[p]

#
お、お風呂に移動したね。[p]

#あかね
寒いよぉ〜。はやく教室に戻ろう。[p]


#

;キャラクター非表示
[chara_hide name="ruru"]



@chara_show name="akane"

#akane
メッセージボックスは、自分の好きな画像を使うこともできるよ[p]



[font color="0x454D51"]
[deffont color="0x454D51"]


;名前部分のメッセージレイヤ削除
[free name="chara_name_area" layer="message0"]

;メッセージウィンドウの設定
[position layer="message0" width="1280" height="210" top="510" left="0"]
[position layer="message0" frame="frame.png" margint="50" marginl="100" marginr="100" opacity="230" page="fore"]

;名前枠の設定
[ptext name="chara_name_area" layer="message0" color="0xFAFAFA" size="28" bold="true" x="100" y="514"]
[chara_config ptext="chara_name_area"]


[link target=*playmusic]【１】うん。再生してください[endlink][r]
[link target=*noplay]【２】いや。今は再生しないで！[endlink]
[s]

*playmusic

[cm]
よし、再生するよ。[l]
@playbgm time="3000" storage=music.ogg loop=true
徐々にフェードインしながら再生することもできるんだ[l][cm]

@jump target="*common_bgm"


*common_bgm



*button_link



;リンクボタンを表示
[glink text="ティラノビルダーの紹介" size=20 width=500 x=30 y=100 color=blue target=tyranobuilder ]
[glink text="制作事例" size=20 width=500 x=30 y=160 color=blue target=example ]
[glink text="応用テクニック" size=20 width=500 x=30 y=220 color=blue target=tech ]
[glink text="役に立つ情報源" size=20 width=500 x=30 y=280 color=blue target=info ]
[glink text="タグリファレンス" size=20 width=500 x=30 y=340 color=blue target=tagref ]

[s]


[cm]
[s]


[s]