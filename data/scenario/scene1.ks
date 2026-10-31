;シーン１ レインキープの街

*start
[cm  ]
[clearfix]
[start_keyconfig]

[bg storage="city.png" time="100"]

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
[chara_new  name="ruru"  storage="chara/ruru/ruru_work.png" jname="ルル" width=490 ]
;キャラクターの表情登録
[chara_face name="ruru" face="happy" storage="chara/ruru/ruru01.png"]
[chara_face name="ruru" face="default" storage="chara/ruru/ruru02.png"]
[chara_face name="ruru" face="get_mony" storage="chara/ruru/ruru_getmony.png"]

;道具屋の店主
[chara_new  name="item_shop"  storage="chara/item_shop/hayao.png" jname="店主" width=400 ]
[chara_face name="item_shop" face="happy" storage="chara/item_shop/hayao2.png"]

;油壷亭メルシナ
[chara_new  name="melsina"  storage="chara/melsina/melsina01.png" jname="メルシナ" width=400 ]
;キャラクターの表情登録
[chara_face name="melsina" face="beer" storage="chara/melsina/melsina02.png"]
[chara_face name="melsina" face="food" storage="chara/melsina/melsina03.png"]

;キャラクター登場
[chara_show  name="ruru" zindex=3 time=3000 wait=false]
[chara_move  name="ruru" left="+=600" wait=false]
[chara_move  name="ruru" left="-=300" anim=true effect="jswing" time=1000 wait=false]

*introduction

;声のSE
;ナレーション
[popopo volume="0"]
;ルル
[popopo frequency="G+" volume="50" chara="ruru"]
;店主
[popopo frequency="C" octave="-1" volume="50" chara="item_shop"]

#
舞台はレインキープという巨大な都市。[p]
普段は街の外の森で獲物を狩って生計をたてている小猛獣ルル[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
今日は余った獲物を市場に売るためにレインキープの街にやってきている。[p]
小さなからだには不釣り合いの大きな麻の袋を背負い[p]
ほどんど胸と腰しか隠れていない魔獣の毛皮を身にまとった[p]
べステア(獣人)の少女ルルは一目で分かりやすく、街の人にも少しは顔が知られてる。[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
行きつけの道具屋の露天までたどり着くと、店主が声をかけてきた[p]

[chara_show  name="item_shop" zindex=3 time=1000 wait=false]

#item_shop
いらっしゃい！[p]
やあ、ルルちゃん、いつも毛皮や牙をありがとう。[p]

#ruru
また、いっぱい買い取ってほしいの・・・[p]

#item_shop
どれどれ・・[p]
こりゃまた、たくさん獲物が取れたね。[p]

#
店主が買い取りの値段をつけている間にルルは露天の品を中を見て回る[p]

#ruru
この髪飾りとか可愛いな[l]
もっとお金をためないと・・・[p]

#
野生で生活しているルルには街のいろんなものがキラキラ輝いてみえる。[p]

#item_shop
ルルちゃん。おまたせ。[l]
どれも、状態が良いものばかりだ。[p]
ルルちゃんの仕留め方がうまいんだろうな[l]
よし、すこしおまけしてあげるよ[p]

#
そういうと店主は市場の相場よりも少し多めの金貨をルルに渡した[p]

[chara_mod name="ruru" face="get_mony" time=0]
[chara_move name="ruru" width="320" left="+=10" top="+=20" time=0] 
[chara_mod name="item_shop" face="happy" time=0]

#ruru
ありがとう・・[p]

#
ルルはぺったんこな胸を巻いていた革の胸当てをずらず[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
ぺったんこのルルの胸の上に、うすピンク色の小さな乳首ついているのが見える。[p]

#ruru
うんしょ・・・うんしょ・・[p]

#item_shop
・・・・・・・・・・・・・[p]
#
店主はその様子をくいいるように観ている。[p]

#item_shop
・・・・・・・・・・・・・[p]
#
そして器用に先ほどの獲物の代金を革の胸当てにしまう[p]


#item_shop
・・・・・・・・・・・・・・[p]
いっぱい、おいしいものを食べて、大きくなるんだよ。[p]

#
ルルの体に激しく興奮する店主をあとにして[p]
今夜泊る宿をさがすのであった[p]

#
テストページはここまでです。[p]
プレイしていただきありがとうございました。[p]
本編は少しずつ作っていますので気長におまちください。[p]
このあとは画面を閉じて終了してください。[p]

[freeimage layer="0"]

;テストページはここまで
[close ask=true]


;宿屋のシーンにジャンプする
@jump storage="scene2.ks"


