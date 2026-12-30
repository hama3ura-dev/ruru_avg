;シーン１ レインキープの街

*start
[cm  ]
[clearfix]
[start_keyconfig]

[bg storage="city.webp" time="100"]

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

;しゃべっているキャラクター表示設定
[chara_config talk_focus="brightness" brightness_value="80"]

;このゲームで登場するキャラクターを宣言
;小猛獣のルル
[chara_new  name="ruru"  storage="chara/ruru/ruru_work.webp" jname="ルル" width=490]
;キャラクターの表情登録
[chara_face name="ruru" face="get_mony" storage="chara/ruru/ruru_getmony.webp"]
[chara_face name="ruru" face="byebye" storage="chara/ruru/ruru_byebye.webp"]
[chara_face name="ruru" face="walk" storage="chara/ruru/ruru_walk.webp"]

;道具屋の店主
[chara_new  name="item_shop"  storage="chara/item_shop/hayao1.webp" jname="店主" width=400]
[chara_face name="item_shop" face="happy" storage="chara/item_shop/hayao2.webp"]

;キャラクター登場
[chara_show  name="ruru" zindex=3 time=3000 wait=false]
[chara_move  name="ruru" left="+=600" wait=false]
[chara_move  name="ruru" left="-=300" anim=true effect="jswing" time=1000 wait=false]

*introduction

;声のSE
;ナレーション
[popopo volume="0"]
;ルル
[popopo frequency="G+" volume="&sf.sound_on==true?30:0" chara="ruru"]
;店主
[popopo frequency="C" octave="-1" volume="&sf.sound_on==true?30:0" chara="item_shop"]

#
この物語は成人向けTRGPオルガナイトでプレイした内容を[r]
テキストアドベンチャー形式にまとめたリプレイゲームです。[r]
３章までを期間限定で無料公開しております。[p]

舞台はレインキープという巨大な都市。[r]
普段は街の外で獲物を狩って生計をたてている[r]
べステア（獣人）の少女ルル[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
今日は余った獲物を市場に売るためにレインキープの街にやってきている。[p]
小さな体に不釣り合いなほどの大きな麻の袋を背負い[r]
魔獣の毛皮を身にまとった少女ルル[p]

彼女は一目で分かりやすく、[r]
それなりに街の人にも顔が知られてる。[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
行きつけの道具屋の露店までたどり着くと、店主が声をかけてきた[p]

[chara_show name="item_shop" zindex=3 time=1000 wait=false]

#item_shop
いらっしゃい！[p]
やあ、ルルちゃん、いつも毛皮や牙をありがとう。[p]

#ruru
今日も、いっぱい買い取ってほしいの・・・[p]

#item_shop
どれどれ・・・[p]
こりゃまた、たくさん獲ってきたね。[p]

#
店主が買い取りの値段をつけている間にルルは露店の品を中を見て回る[p]

#ruru
この髪飾りとか可愛いな[r]
もっとお金をためないと・・・[p]

#
野生の生活しているルルには[r]
街のいろんなものがキラキラ輝いてみえる。[p]

・[p]
・・[p]

#item_shop
ルルちゃん、おまたせ。[l][r]
どれも、状態が良いものばかりだ。[p]
ルルちゃんの仕留め方がうまいんだろうな[l][r]
すこしおまけしてあげるよ[p]

#
そういうと店主は相場より多めの金貨をルルに渡した[p]

[chara_mod name="ruru" face="get_mony" time=0]
[chara_move name="ruru" width="320" left="+=10" top="+=20" time=0] 
[chara_mod name="item_shop" face="happy" time=0]

#ruru
いつも、ありがとう・・[p]

#
ルルはもらったお金をしまうために[l][r]
胸を隠していた薄い布を少し下げる[p]

#ruru
うんしょ・・・うんしょ・・[p]

#
まだ幼く、ぺったんこのルルの胸[l][r]
その先端に、うすピンク色の小さな乳首ついているのが見える。[p]

#ruru
うんしょ・・・うんしょ・・[p]

#item_shop
・・・・・・・・・・・・・[p]
#
店主はその様子をくいいるように観ている。[p]

#item_shop
・・・・・・・・・・・・・[p]

#ruru
うんしょ・・・うんしょ・・[p]

[chara_mod name="ruru" face="byebye" time=0]

#
そして器用に先ほどの代金を胸布にしまい終えると[l][r]
満面の笑みで店主に大きく手をふる[p]

#item_shop
・・・・・・・・・・・・・・[l][r]
いっぱい、おいしいものを食べて、大きくなるんだよ。[p]

#
胸を巻いている薄い布を直すルル[r]
しかし、布が薄いため、[r]
くっきりと乳首の突起が浮かびあがって見える[p]

#item_shop
・・・・・・・・・・・・・・[p]

#
店主はいつも、それを見て興奮するのであった[p]
[chara_hide name="item_shop"]

[chara_mod name="ruru" face="walk" time=0]

#
店主が自分へ向ける感情など、つゆしらず[r]
ルルは露店をあとにする。[p]
今夜泊まる宿をさがして[r]
夕方のレインキープの街を歩くのであった。[p]
・・・・・・[p]


[freeimage layer="0"]

;宿屋のシーンにジャンプする
@jump storage="scene2.ks"
