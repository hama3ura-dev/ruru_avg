;マイコノイド幼女との戦闘

*start
[cm]
[clearfix]
[start_keyconfig]

[bg storage="mushroom_forest.webp" time="100"]
[wait time="10"]

;戦闘BGM
[playbgm storage="maou_bgm_neorock49.mp3" volume=20 restart=true]

;メニューボタンの表示
[showmenubutton]

;メッセージウィンドウの設定
[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]

;文字が表示される領域を調整
[position layer=message0 page=fore margint="45" marginl="50" marginr="70" marginb="60"]


;メッセージウィンドウの表示
@layopt layer=message0 visible=true

;体力ゲージの表示
[layopt layer="1" visible=true]

;キャラクターの名前が表示される文字領域
[ptext name="chara_name_area" layer="message0" color="white" size=28 bold=true x=180 y=510]

;上記で定義した領域がキャラクターの名前表示であることを宣言（これがないと#の部分でエラーになります）
[chara_config ptext="chara_name_area"]

;しゃべっているキャラクター表示設定
[chara_config talk_focus="brightness" brightness_value="85"]

;このゲームで登場するキャラクターを宣言
;小猛獣のルル
[chara_new  name="ruru"  storage="chara/ruru/ruru_standing1.webp" jname="ルル" width=300 ]
;キャラクターの表情登録
[chara_face name="ruru" face="shyness" storage="chara/ruru/ruru_standing2.webp"]

;キノコ
[chara_new  name="mushroom"  storage="chara/enemy/mushroom1.webp" jname="キノコ" width=300 ]
[chara_face name="mushroom"  face="cry" storage="chara/enemy/enemy/mushroom1.webp"]

;松茸
[chara_new  name="matutake"  storage="chara/enemy/matutake1.webp" jname="マツタケ" width=300 ]
;[chara_face name="matutake"  face="cry" storage="chara/enemy/mushroom/matutake1.webp"]

;マイコノイド
[chara_new  name="myconoid"  storage="chara/myconoid/myconoid1.webp" jname="マイコノイド" width=300 ]
[chara_face name="myconoid"  face="cry" storage="chara/myconoid/myconoid2.webp"]




;ルル登場
[chara_show  name="ruru" zindex=3 reflect=true time=100 wait=false]


;マイコノイド登場
[chara_show  name="myconoid" zindex=3 reflect=true time=100 wait=false]


[iscript]
//ルルのパラメータ
f.ruru={STR:8,HP:20,MHP:20,BS:2,FACE:'chara/ruru/ruru_face1.webp'}

//敵のパラメータ
tf.enemy = [
    {NAME:"キノコＡ",STR:2,HP:10,MHP:10,FACE:'chara/enemy/mushroom_face1.webp'},
    {NAME:"マツタケＡ",STR:4,HP:20,MHP:20,FACE:'chara/enemy/matsutake_face1.webp'},
    {NAME:"マイコノイド",STR:6,HP:30,MHP:30,FACE:'chara/myconoid/myconoid_face1.webp'}
];
[endscript]

 

*main_battle

;戦闘

[layopt layer="2" visible=true]

;顔グラフィックと体力バー
;ルル
[image name="ruru_face" layer="1" x="50" y="20" width="100" height="100" storage=&f.ruru.FACE]
[start_progressbar name="ruru" max=&f.ruru.MHP value=&f.ruru.HP layer=1 x="50" y="120" width="100" height=10 time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext layer="2" text="ルル" bold="true" size="15" x="50" y="100" color="0x000000" edge="0x000000"]

;敵１
[image name="enemy1_face" layer="1" x="50" y="140" width="100" height="100" storage=&tf.enemy[0].FACE]
[start_progressbar name="enemy1" max=&tf.enemy[0].MHP value=&tf.enemy[0].HP layer=1 x="50" y="240" width="100" height="10" time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext name="enemy1_name" layer="2" text="&tf.enemy[0].NAME" bold="true" size="15" x="50" y="220" color="0x000000" edge="0x000000"]

;敵２
[image name="enemy2_face" layer="1" x="50" y="260" width="100" height="100" storage=&tf.enemy[1].FACE]
[start_progressbar name="enemy2" max=&tf.enemy[1].MHP value=&tf.enemy[1].HP layer=1 x="50" y="360" width="100" height="10" time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext name="enemy2_name" layer="2" text="&tf.enemy[1].NAME" bold="true" size="15" x="50" y="340" color="0x000000" edge="0x000000"]

;敵３
[image name="enemy3_face" layer="1" x="50" y="380" width="100" height="100" storage=&tf.enemy[2].FACE]
[start_progressbar name="enemy3" max=&tf.enemy[2].MHP value=&tf.enemy[2].HP layer=1 x="50" y="480" width="100" height="10" time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext name="enemy3_name" layer="2" text="&tf.enemy[2].NAME" bold="true" size="15" x="50" y="460" color="0x000000" edge="0x000000"]

;顔アイコン



[glink_config auto_place="true" show_time="300"]
[position left="160" top="500" width="1000" height="200" visible="true"]
[position margint="45" marginl="50" marginr="70" marginb="60"]

#
どの敵を攻撃する？[l]
[if exp="tf.enemy[0].HP > 0"]
[glink color="btn_06_blue" horizontal=left text=&tf.enemy[0].NAME target="*enemy0"]
[endif]
[if exp="tf.enemy[1].HP > 0"]
[glink color="btn_06_blue" horizontal=left text=&tf.enemy[1].NAME target="*enemy1"]
[endif]
[if exp="tf.enemy[2].HP > 0"]
[glink color="btn_06_blue" horizontal=left text=&tf.enemy[2].NAME target="*enemy2"]
[endif]
[glink color="btn_06_blue" horizontal=left text="妖精の丸薬を使用"  target="*use_item"]

[s]

*use_item
#
アイテムを使った[p]
[jump target=*main_battle]

*enemy0
[eval exp="tf.target_enemy = 0"]
[jump target=*ruru_attack]

*enemy1
[eval exp="tf.target_enemy = 1"]
[jump target=*ruru_attack]

*enemy2
[eval exp="tf.target_enemy = 2"]
[jump target=*ruru_attack]

*ruru_attack
#
ルルの攻撃[l][r]
20面ダイスを振ります。[p]
[dice roll=20 output="tf.ruru_dice_result" scale=2]
[wait time=1000]
#
ダイスの目は[emb exp="tf.ruru_dice_result"] ＋ 武術：[emb exp="f.ruru.STR"] ＝ 
[eval exp="tf.ruru_dice_result = tf.ruru_dice_result + f.ruru.STR"]
[emb exp="tf.ruru_dice_result"][p]
[dice_hide]

#
[emb exp="tf.enemy[tf.target_enemy].NAME"]の防御[p]
[dice roll=20 output="tf.enemy_dice_result" scale=2]
[wait time=1000]
#
ダイスの目は[emb exp="tf.enemy_dice_result"] + 武術：[emb exp="tf.enemy[tf.target_enemy].STR"]
[eval exp="tf.enemy_dice_result = tf.enemy_dice_result + tf.enemy[tf.target_enemy].STR"]
＝ [emb exp=eval exp="tf.enemy_dice_result"][p]

[if exp="tf.ruru_dice_result == tf.enemy_dice_result"]
#
引き分け[p]
[endif]

[if exp="tf.ruru_dice_result < tf.enemy_dice_result"]
#
ルルの攻撃は防がれた！[p]
[endif]

[if exp="tf.ruru_dice_result > tf.enemy_dice_result"]
#
ルルの攻撃成功！[p]
[dice roll=6 output="tf.ruru_damege_result"]
[wait time=1000]
[emb exp="tf.enemy[tf.target_enemy].NAME"] に [emb exp="tf.ruru_damege_result"]のダメージ[p]
[eval exp="tf.enemy[tf.target_enemy].HP=tf.enemy[tf.target_enemy].HP-tf.ruru_damege_result]
    [if exp="tf.enemy[tf.target_enemy].HP <= 0"]
        [emb exp="tf.enemy[tf.target_enemy].NAME"]を倒した[p]
    [endif]
[endif]




[value_progressbar name="hp" value=[emb exp="tf.test"] time=500]
[dice_hide]


[value_progressbar name="enemy1" value=[emb exp="tf.test"] time=500]
[dice_hide]

[jump target=*main_battle]

;=================================================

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




