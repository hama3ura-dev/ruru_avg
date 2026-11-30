;シーン3　油壷亭　公衆浴場

*start

[cm]
[clearfix]
[start_keyconfig]

;お風呂
[playbgm storage="maou_bgm_ethnic22.mp3" volume=15 restart=true]


[bg storage="public_bath.webp" time="100"]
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

;しゃべっているキャラクター表示設定
[chara_config talk_focus="brightness" brightness_value="80"]

;このゲームで登場するキャラクターを宣言
;小猛獣のルル
[chara_new  name="ruru"  storage="chara/ruru/ruru_standing1.webp" jname="ルル" width="350" ]
;キャラクターの表情登録
[chara_face name="ruru" face="back" storage="chara/ruru/ruru_lookback.webp"]
[chara_face name="ruru" face="nude" storage="chara/ruru/ruru_nude.webp"]
[chara_face name="ruru" face="buruburu" storage="chara/ruru/ruru_buru.webp"]

;少女好きなゴブリン　ゴブロリン
[chara_new  name="goblin" storage="chara/goblin/goblin_nude.webp" jname="ゴブロリン" width="350"]
;キャラクターの表情登録
[chara_face name="goblin" face="shyness" storage="chara/goblin/goblin_covereye.webp"]
[chara_face name="goblin" face="surprised" storage="chara/goblin/goblin_surprised.webp"]
[chara_face name="goblin" face="shyness2" storage="chara/goblin/goblin_shyly.webp"]

;メイド鳥さん(メイドリー)
[chara_new  name="maidry"  storage="chara/maidry/maidry_angry.webp" jname="メイド鳥" width="300"]

;声のSE
;ナレーション
[popopo volume="0"]
;ルル
[popopo frequency="G+" volume="&sf.sound_on==true?30:0" chara="ruru"]
;ゴブロリン
[popopo frequency="F" octave="-1" volume="&sf.sound_on==true?30:0" chara="goblin"]
;メイド鳥
[popopo frequency="E" volume="&sf.sound_on==true?30:0" chara="maidry"]


;ルル登場
[chara_show  name="ruru" zindex=3 reflect=true time=3000 wait=false zindex="5"]
[wt]
;ルルの位置を縮小したときも下に固定する
[iscript]
$(".ruru").css({
    "transform-origin":"center bottom"
});
[endscript]

#
冒険者の宿 油壺亭の共同風呂までやってきた[p]

#ruru
思ったよりも広いお風呂だね[p]

#
この時間は、お風呂場にはルルしかい居ないようだ[p]

#ruru
うんしょ・・・うんしょ・・・[p]

#
お風呂に入るため、胸布と腰巻を脱いで脱衣籠に入れる[p]
野生での生活でしばらくお風呂にはいれてないルルの衣服は[l][r]
オスを引き付けるような、ちょっといい匂いがする[p]

;★服のカットイン

;ルル 背中を見せる
[chara_mod name="ruru" face="back" time=0]
[wait time="10"]

#ruru
久しぶりのお風呂だ～[p]

#
脱衣所で体を隠すものを完全に脱ぎ去り[l][r]
すっぽんぽんになったルルは元気よく湯舟に向かう[p]
テトテト[p]
しっぽをふりながら、湯舟に近づき・・・[p]
ザブーン[p]
そのまま飛び込んで湯舟に飛び込む[p]

[chara_mod name="ruru" face="nude" time=0]
[chara_move name="ruru" top="+=450" time="1000" anim="true" effect="jswing"] 
[wait time="10"]

#
誰もいないので遠慮なくお風呂を堪能する[p]


;ゴブロリン登場
[chara_show  name="goblin" zindex=3 reflect=true time=3000 wait="false" zindex="3" ]
[wt]

;ゴブロリンの位置を縮小したときも下に固定する
[iscript]
$(".goblin").css({
    "transform-origin":"center bottom"
});
[endscript]

#
しばらくすると、脱衣所に誰かの気配がある。[p]

#goblin
あれれ、先に入ってる人がいたんだ。[p]

[chara_move name="ruru" top="-=250" time="1000"  anim="true" effect="jswing"] 
[wait time="10"]

#ruru
はふー[p]
#
お湯にもぐって泳いでいたルルが頭を出す[p]


[chara_mod name="ruru" face="buruburu" time=100]
[wait time="10"]

#ruru
ブルブル[p]
#
首を振って濡れた髪のお湯を払う[p]

[chara_mod name="ruru" face="nude" time=100]
[wait time="10"]

#
そして入ってきた人物に目をやる。[p]
あまり警戒する様子はない。[p]

[chara_mod name="goblin" face="shyness" time=0]
[wait time="10"]

#goblin
わ！・・お風呂から女の子が出てきた！[p]

#ruru
ん・・・・[l][r]
ルルお邪魔？[p]

[chara_mod name="goblin" face="default" time=0]
[wait time="10"]

#goblin
じゃ・・じゃまなんて！[l][r]
全然そ、そんなこと、ないよ[p]

[chara_move name="ruru" top="-=100" time="1000" anim="true" effect="jswing"] 

#
ルルは湯舟のなかから、おへそのところまでザブンと膝立ちする[p]
ぺったんこの胸があらわになる。[p]
お湯でぬれた肌がキラキラと水をはじいて光る。[p]

#goblin
こんなところに幼女が居るなんてビックリしただけ[p]
ボクは、ゴブロリンっていうんだ。[p]
キミの名前は？[p]

#
ゴブロリンと名乗る、緑の肌の男の子はルルのぺったんこな胸を凝視している。[p]
すでに、おちんちんが、かなり勃起してるものの、[l][r]
皮を被ったままで亀頭は先端しか出ていない[p]

#ruru
変な名前なの。[p]
[p]
ルルの名前はルル。[l][r]
二つ名は、小猛獣のルル。[p]

#
自分に指を指しながら言う。[p]
目の前でもじもじしているゴブロリンの勃起包茎に目が行く。[p]

#ruru
キミ・・・交尾したいの？[p]

#
遠慮なく、ド直球でもじもじするゴブロリンに質問する。[p]

[chara_mod name="goblin" face="surprised" time=0]
[wait time="10"]


#goblin
え？え・え、こ、こうび・・・[l][r]
したくないといえばウソになるけど[p]
したいかといえば・・[l][r]
えーとえーと[p]

#
ゴブロリンはド直球な質問にもじもじしてる[p]

#goblin
ぼ、ぼくは[l][r]
本当は細ロリがすきなんだけど[p]
キミみたいな、ぷにロリも[l][r]
きらいではないしむしろ・・[l][r]
えっちしたいきもちが・・[p]

#
もじもじいいながら、なかなかはっきりしない、[l][r]
おそらく童貞のゴブリン君[p]

#ruru
ん。[l][r]
ルルに勝てたら、してもいいけど。[l][r]
多分難しいと思う。[p]
キミ弱そうだから・・[p]

#
ルルはゴブロリンの包茎をじろじろ見かえしながら[l][r]
ゆっくりと湯から立ち上がる。[l][r]
裸を隠そうとしない。[p]

[chara_move name="ruru" top="-=100" time="2000"  anim="true" effect="jswing"] 
[wait time="10"]

#goblin
わ、わ、わ・・スジが・・[l][r]
スジがくっきりみえちゃってるよ[p]

#
なだらかな、お腹から恥丘にむかって幼い少女の体の上をお湯が水玉になって滑り落ちる。[p]
お湯からあがったルルの体は温まってすこし、ピンク色になっている。[p]
隠すものがない、幼いルルの体を見て、ゴブロリンは完全に勃起してしまった。[p]

#goblin
勝てたらって・・・何の勝負？[p]

#
ゴブロリンのおちんちんから、すでに先走り汁が糸を引いて垂れてきてる[p]

#ruru
ん。[p]
ルル、交尾は強いオスとがいいの。[p]

#
とは言え、目の前のゴブロリンは自分より強そうには見えないし、[p]
ここで戦うのは店に迷惑と・・首を傾げてどうしようと悩む[p]

[chara_mod name="goblin" face="shyness2" time=0]
[wait time="10"]

#goblin
そ、そうだ・・・もし・・・キミが嫌じゃなかったらだけど[l][r]
お互いに舐めっこして先にイっちゃったほうが負けって勝負はどう？[p]
ボクは皮を被ってるから防御力は高いよ[p]

#
ゴブロリンがよくわからない自慢をしながら、勝負の提案をしてくる[p]

#goblin
ボクは紳士だから、お互いに愛がないエッチはしない主義なんだ[l][r]
こんな小さい子にはもってのほかだし・・・[p]
ぶつぶつ・・・[l][r]
だから、まずは、お互いに、お口どうしでペロペロするぐらいが最適だと・・・[p]
ボクはロリコン紳士なんだ[p]

#ruru
ふーん・・・分かった。[l][r]
じゃあ、えっちの強さを見せて。[p]

#
ちょっと騙されてる気がしなくもないが、[l][r]
冒険者にとっては性技も立派な力という事で納得し、[l][r]
堂々とゴブリン君に近づいて押し倒す[p]

[chara_mod name="goblin" face="surprised" time=0]
[wait time="10"]

#goblin
え、え・・・[l][r]
キミから上になってくれるんだ・・[l][r]
積極的[p]

*caress_battle

#
既に成年の身長のゴブリンがケモノ耳の幼女に押し倒されたような状態になる[p]
頭一つ分ぐらい身長がゴブリンの方が高いにもかかわらず、[l][r]
ゴブリンは簡単に仰向けに押し倒されてルルに馬乗りにされてしまう。[p]
上になったルルは素早く、くるっと反転してお尻をゴブリンの顔の方に向ける。[p]
ちょうど股間のワレメがゴブリンの鼻を押し付けるようにちょこんと座るルル[l][r]
目の前にぴったり閉じたワレメが迫ってきて、フル勃起だ[p]


;ルルとゴブロリン 縮小して画面横に
[chara_mod name="goblin" face="default" time=0]
[chara_move name="goblin" left="100"   zindex="2" effect="jswing" width="200" top="+=45"]
[chara_move name="ruru"   left="220"  zindex="3" effect="jswing" width="200"]

;69スタイル
[image layer="0" visible="true" name="cut-in" left="-950" y="10" storage="scene3/69style.webp" width="800" wait="true"]
[wait time="500"]
[anim name="cut-in" left="+=1350" effect="jswing" time="500"] 
[wa]
[l]

#goblin
ふごっ！[p]

#
ルルはゴブリンの顔に自分の股間を押し当てて、[l][r]
両手でいきりたつゴブリンの包茎ちんちんをしごきはじめる。[p]
シックスナインの姿勢でゴブリンの顔にルルがまたがる形で[l][r]
お互いの性器を攻め合うバトルが始まった。[p]

;バトルの説明
#
これからサイコロを使った簡単なバトルをします。[l][r]
20面体ダイスにお互いのご奉仕技能を足した数値が大きいほうが攻撃になります。[p]
攻撃が成功した側は6面体サイコロを振ってダメージを決めます。[p]
先に耐久力が0に方が負けです。[p]

[iscript]
//ルルのパラメータ
f.ruru={STR:4,HP:10,MHP:10,BS:2,FACE:'chara/ruru/ruru_face_nude1.webp'}

//ゴブリンのパラメータ
tf.goblin = {NAME:"ゴブロリン",STR:2,HP:10,MHP:10,FACE:'chara/goblin/goblin_face1.webp'}
[endscript]

[layopt layer="2" visible=true]

;バトルルーチン メイン
*main_battle

;前のカットインの非表示にする
[free name="cut-in" layer="0"]
[free name="cut-in2" layer="0"]

;顔グラフィックと体力バー
;ルルの体力バー
[image name="ruru_face" layer="1" x="50" y="20" width="100" height="100" storage=&f.ruru.FACE]
[start_progressbar name="ruru_hp" max=&f.ruru.MHP value=&f.ruru.HP layer=1 x="50" y="120" width="100" height=10 time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext layer="2" text="ルル" bold="true" size="15" x="50" y="100" color="0x000000" edge="0x000000"]

;ゴブロリンの体力バー
[image name="goblin_face" layer="1" x="50" y="140" width="100" height="100" storage=&tf.goblin.FACE]
[start_progressbar name="goblin_hp" max=&tf.goblin.MHP value=&tf.goblin.HP layer=1 x="50" y="240" width="100" height="10" time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
[ptext layer="2" text="ゴブロリン" bold="true" size="15" x="50" y="220" color="0x000000" edge="0x000000"]

;戦闘メニュー
[glink color="btn_06_blue" horizontal=left text="ゴブロリンを攻める" target="*attack"]
[glink color="btn_06_blue" horizontal=left text="降参" target="*ruru_lose"]
[s]

*attack
#
ルルの攻撃[l][r]
20面ダイスを振ります。[p]

[dice roll=20 output="tf.ruru_dice_result" scale=2]
[playse storage="大きいシングルダイス2.mp3" loop=false ]
[wait time=1000]
#
ダイスの目は[emb exp="tf.ruru_dice_result"] ＋ 奉仕：[emb exp="f.ruru.STR"] ＝ 
[eval exp="tf.ruru_dice_result = tf.ruru_dice_result + f.ruru.STR"]
[emb exp="tf.ruru_dice_result"][p]
[dice_hide]

#
ゴブロリンの攻撃[l][r]
20面ダイスを振ります。[p]

[dice roll=20 output="tf.goblin_dice_result" scale=2]
[playse storage="大きいシングルダイス2.mp3" loop=false ]
[wait time=1000]
#
ダイスの目は[emb exp="tf.goblin_dice_result"] + 奉仕：[emb exp="tf.goblin.STR"]
[eval exp="tf.goblin_dice_result = tf.goblin_dice_result + tf.goblin.STR"]
＝ [emb exp=eval exp="tf.goblin_dice_result"][p]
[dice_hide]

[if exp="tf.ruru_dice_result == tf.goblin_dice_result"]
#
引き分け[p]
[endif]


[if exp="tf.ruru_dice_result < tf.goblin_dice_result"]
    #
    ゴブロリンの攻撃成功！[p]
    [dice roll=6 output="tf.goblin_damege_result"]
    [playse storage="大きいシングルダイス2.mp3" loop=false ]
    [wait time=1000]
    #
    ルルに[emb exp="tf.goblin_damege_result"] のダメージ[p]
    [dice_hide]
    [switch exp=tf.goblin_damege_result]
    [case is=1]
        #goblin
        よーし、ボクの攻撃[p]
        ;ダイス１：ゴブリンのクンニ攻撃
        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack1.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]

        #
        ゴブロリンは必死でルルの幼いマンコにすいつく[p]
        割れ目から覗いたクリトリスをぺろぺろなめまわす[p]
        #ruru
        んっ・・・[l][r]
        いやぁん[p]
        #
        ルルは女の子共通の弱点を責められてびくびくと震える。[p]
    [case is=2]
        #goblin
        この攻撃に耐えれるかな？

        ;ダイス2：ゴブリンの肛門攻撃
        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack2.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]
        #
        そう言うと、ゴブロリンは両手の親指をルルの肛門にあてがう[l][r]
        そして、キュっと閉じた、ちいさなお尻の穴にさしこんでいく[p]
        #ruru
        あっうぅ・・[p]
        #
        たまらず甘い声をあげるルルにゴブロリンは容赦なく[l][r]
        自分の親指でルルの肛門を割開く[p]
        #goblin
        や、、、やわらかい[l][r]
        女の子の肛門ってこんなに柔らかいのかな？[l][r]
        痛がってないし・・・[p]
        #ruru
        お尻の穴・・・・やぁん[p]
        #
        くちでは嫌がってるものの、肛門はひくひくして[l][r]
        ピンク色の内側が見えるほどだ。[p]
        しなやかに開いてうごめくルルの腸内は[l][r]
        この年齢で、いろんな異物を挿入された経験をものがたっている[p]

        #goblin
        もしかして、ルルちゃん、お尻でえっちしたことがあるの？[p]
        #ruru
        ルル、たまにしかお尻でエッチすることないもん[p]
        #
        ルルのお尻の穴から、ねっとりとした腸液が垂れてきて[l][r]
        おまんこからの愛液とまざって、ゴブロリンの鼻先に垂れてくる[p]
        #ruru
        ゆび・・気持ちいいのぉ[p]
        #
        ルルのしっぽがぴくっと動き、あれだけ開いていた肛門がキュっと小さくすぼまる。[p]
    [case is=3]
        #goblin
        ルルちゃんのおまんこ、くぱぁってしちゃうぞ・・・[p]

        ;ダイス3：ゴブリンのくぱぁ攻撃
        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack3.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]
        #
        ゴブロリンはルルのマンコをゆっくり開く[l][r]
        くぱぁ[l][r]
        褐色の肌を割開いてサーモンピンクの女の子の中が見える[p]
        #ruru
        やぁん・・・[p]
        #
        ルルは中まで見られた恥ずかしさに、少し顔が赤くなる。[l][r]
        尿道や子宮口までルルの恥ずかしい箇所が丸見えになる。[p]
        #goblin
        ルルの一番大事なところが見えちゃってるよ[p]
        #
        くちゅっという愛らしい音をたてて、ルルの愛液がにじみ出る[p]
        #goblin
        あれ？あれれ？[l][r]
        処女膜がない・・・[p]
        #ruru
        ルル・・処女じゃないよ[l][r]
        今より、もっと小さい頃に育ててくれた[l][r]
        魔獣さんに、処女膜を破られちゃったの・・[p]

        #
        とんでもない事をルルは、しれっと言う。[p]
        自分よりずっと年下の幼女が、すでに経験済だったことに対して[l][r]
        ゴブロリンは激しいジェラシーと衝撃をうける[p]
        #goblin
        えっえっ・・処女じゃないって・・[l][r]
        ボクもエッチしてもいいてこと？[p]
        #
        ゴブロリンの理性が吹き飛ぶ[p]

    [case is=4]
        #
        ゴブロリンはルルのクリトリスを重点的に攻める[p]

        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack4.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]

        #
        小さなワレメからかわいらしく、ちょこんとはみ出しているルルのクリトリス[p]
        包皮におおわれて小さなツボミのように、自己主張をしている[p]
        #goblin
        女の子のココって、どうなってるんだろう[p]
        #
        人差し指と親指でルルをクリトリスを軽く摘まむ[l][r]
        包皮におおわれたルルの一番感じる部分はコリコリとした芯があるように感じられる[p]
        #goblin
        あ、この包皮すこし剥ける[p]
        #ruru
        あぅん・・[l][r]
        そこ・・そこ・・感じる[p]
        #
        ぐいっと力をいれると、コリっとした指の感覚から、[l][r]
        ルルの包皮におおわれたつぼみから、明るいピンク色の乙女の芯が顔を出す[p]
        ゴブロリンは初めて見るルルのおんなのこおちんちんに興奮しながら[l][r]
        包皮の上から自分がオナニーのときにするように、シコシコとしごいてみる[p]
        #goblin
        すごい・・こんな小さな子でも、コリッコリになってる。[p]
        #
        シコシコ[l][r]
        シコシコ[p]
        シコシコ[l][r]
        シコシコ[p]
        #ruru
        ああん、まって・・・[l][r]
        そんなに、そこばっかり攻められると・・・[p]
        #
        ルルは激しくヨガって、体が大きく痙攣する[l][r]
        効果は抜群だ！[p]
    [case is=5]
        #
        ゴブロリンはルルの膣にゆっくり指をいれてみる。[p]

        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack5.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]

        #ruru
        そこ・・そこの[l][r]
        いいのぉ[p]
        #goblin
        やわらかい・・・どんどん指がはいってくよ[l][r]
        女の子の中ってこんなにあったかいんだ・・・[p]
        ボク、趣味で絵を描いてるんだけど[l][r]
        本当のおんなのこを知らなくて。いつも想像で描いてたんだ[p]
        これは良い資料になるぞぉ[p]
        #
        ゴブロリンは初めて知る女のこの秘部に興味深々だ[p]
        人差し指でずぼずぼ出し入れをしているうちに[l][r]
        ルルの愛液がどんどんでてきて[l][r]
        指の滑りが早くなってくる[p]
        #goblin
        すごい・・・ボクの指が・・二本もはいる[p]
        この動きをしっかりと目に焼き付けて[l][r]
        趣味のゲーム制作に生かすぞ！[p]
        ルルちゃんをイカせて、ボクのゲームにもイカすぞ！[p]
        じゅぼじゅぼ[l][r]
        じゅぼじゅぼ[p]
        じゅぼじゅぼ[l][r]
        じゅぼじゅぼ[p]
        #ruru
        そこ・・そこすごい[l][r]
        もっと・・・もっと奥まで突いてほしいのぉ・・・[p]
    [case is=6]
        #goblin
        よおし、ゴブリンのツノで攻めちゃうぞ[p]

        [free name="cut-in" layer="0"]
        [wait time="100"]
        [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblion_attack6.webp" width="800" wait="false"]
        [wait time="100"]
        [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
        [wa]
        [l]

        #
        ゴブロリンは自分の頭の先端にある白いツノをルルのマンコに押し当てる[p]
        #goblin
        それ、ぐりぐり・・・[p]
        はいっちゃうぞぉ[l][r]
        ボクの太いツノがはいっちゃうぞぉ[p]
        #ruru
        おちんちんが小さいからって、ツノまで使うなんて、卑怯・・[p]
        #goblin
        そんな事いってれるのもいつまでかな・・[l][r]
        それそれ、先端がキミのマンコを押し開くぞ～[p]
        #
        つぷ・・・とルルのマンコがツノで押し開かれ[l][r]
        大量の愛液が とぷんと垂れる。[p]
        そのまま、ツノをつたって、ゴブロリンの青い長い髪をシャンプーのように濡らしていく[p]
        #goblin
        強がりいってるけど、ココは大洪水じゃないか[p]
        イッちゃえ！　イッちゃえ！[p]
        #
        ゴブロリンは頭を前後に大きく動かしてピストン運動を始める[p]
        #ruru
        ああん・・・・[p]
        だめーーーー[p]
        すごい・・・すごいよぉ。[p]
        本当のおちんちんみたい。[p]
        入ってくる奥まではいってくるよぉ[p]
        #
        ルルは涙をいっぱいためながら、ゴブロリンお太くて堅いツノを受け入れる。[p]
        激しく前後に動く頭の動きにあわせて、ルルの腰も前後に動く。[p]
        コンコンコン[p]
        ゴブロリンのペニスだと届かないぐらいのルルの奥まで、太くで堅いツノが貫く。[p]
        ルルのお腹をツノによってボコっと突き上げる[p]
        #ruru
        ひぎぃい・[l][r]
        しゅごい・・・・しゅごいい・・・[p]
        #
        このまま続ければルルは完全にイキそうだ[p]
    [case]
    [endswitch]
    [eval exp="f.ruru.HP=f.ruru.HP-tf.goblin_damege_result"]
    [value_progressbar name="ruru_hp" value=&f.ruru.HP time=500]
    [if exp="f.ruru.HP <= 0"]
        [image name="ruru_face" layer="1" x="50" y="20" width="100" height="100" storage="chara/ruru/ruru_face_nude2.webp"]
        #ruru
        いぐぅ[l][r]
        ルルいっちゃう[p]
        #
        ゴブロリンに負けてしまった[p][p]
        [jump target="*ruru_lose"]
    [endif]
[endif]
[if exp="tf.ruru_dice_result > tf.goblin_dice_result"]
    #
    ルルの攻撃成功！[p]
    [dice roll=6 output="tf.ruru_damege_result"]
    [playse storage="大きいシングルダイス2.mp3" loop=false ]
    [wait time=1000]
    #
    ゴブロリンに[emb exp="tf.ruru_damege_result"] のダメージ[p]
    [dice_hide]

        [switch exp=tf.ruru_damege_result]
        [case is=1]
            #
            ルルはゴブロリンの小振りな包茎おちんちんに舌を這わせる。[p]
            
            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack1.webp" width="800" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]
            #            
            反撃を待つこともなく唾液を塗りたくかのように竿全体を舐め回す[p]
            #goblin
            あ・・う・・・[p]
            #
            ゴブリンの体がビックと跳ねる[p]
            #ruru
            まだまだ、こんなのでイッちゃだめだよ・・[p]            
            #
            ルルの絶妙な攻撃を必死で耐えるゴブロリン[p]
            #goblin
            あひぃん・・・[l][r]
            ま、まだ平気だぞ・・・[p]

        [case is=2]
            #
            ルルはゴブロリンのおちんちんの皮を軽く剥いてみる[l][r]

            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack2.webp" width="800" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]

            #
            ずっと包皮の下に隠れていた亀頭の先端が頭を出す[p]
            #goblin
            うっ・・・[p]
            #
            ほとんど空気の触れることのなかった、包皮の下から[l][r]
            芳醇な香りがただよってくる[p]
            #ruru
            くちゃいから舐めちゃう[p]
            #
            ルルは軽く剥きたての亀頭を口の中にふくんで[l][r]
            くちゅくちゅと唾液で亀頭のお掃除をする[p]
            #goblin
            あ、あああああ、そこビンカンなんだ・・・[l][r]
            い・・いいいぃ・・[p]
            #
            ゴブロリンの声が二人しかいない共同浴場に響き渡る[p]
            #ruru
            キミ、攻められて声あげるなんて女の子みたい・・・[p]
            #
            その言葉にゴブロリンは顔を真っ赤にしながら耐えている[l][r]
            どうやらプライドだけは高いようだ[p]
        [case is=3]
            #
            ルルは、剥きたてのゴブロリンのペニスの皮を[l][r]
            はむっと甘噛みする[p]

            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack3.webp" width="800" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]

            #goblin
            ああん・・・・[l][r]
            ボクの皮・・・伸びちゃうよぉ・・・[p]
            #
            そのまま、ルルは、睾丸を手で優しくつつみながら[l][r]
            ゴブロリンの包茎ペニスの先からあふれ出る愛液を啜り続ける。[p]
            はむん！[l][r]
            ちゅるん！！[p]
            睾丸を手でもてあそぶかのように[l][r]
            やさしく、ころころと刺激する[p]
            
            #ruru
            男の子って、このたまたまも気持ちいいんだ・・・[p]
            #
            いままで、人に触られたことのない睾丸を重点的に刺激されて
            ゴブロリンの玉袋のしわがブルブルと震える[p]
            #goblin
            あ～ん・・・・たまたま[l][r]
            そんなにいじっちゃ・・だめぇぇ・・・[p]
        [case is=4]
            #
            ルルはゴブロリンの竿をやさしくしごき始める[p]

            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack4.webp" width="800" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]

            #
            し～こ　し～こ[l][r]
            し～こ　し～こ[p]
            し～こ　し～こ[l][r]
            し～こ　し～こ[p]
            #ruru
            ねえねえ、キミって本当にロリコンなの？[p]
            #goblin
            え、え、ロリというか、紳士のたしなみというか[l][r]
            どちらかといえば胸が小さい女性が好きなだけで・・[l][r]
            ちっちゃい子が好きかというと[p]
            #ruru
            だから、いままで童貞で[l][r]
            ルルみたいな幼女にしか欲情できないんだ・・・[p]
            #goblin
            ぐはぁ[p]
            #
            精神的なダメージがゴブロリンを貫く[p]
        [case is=5]
            #ruru
            奥までぱっくん❤[p]

            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack5.webp" width="800" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]

            #
            ゴブロリンのギンギンに勃起したペニスを[l][r]
            ルルは喉のおくまで入れて吸い上げる[p]
            #goblin
            あっ・・あっ・・・あっ・・・[p]
            激しい・・[p]

            #ruru
            うぼぉ[p]

            #
            吸い付くようなルルのバキュームフェラでゴブロリンの[r]
            いきり立つペニスを喉ちんこの奥まで迎え入れる[p]
            
            #ruru
            じゅぽぉ・・・[l][r]
            じゅぽぉ・・・・・[p]

            #
            野生のワイルドなルルのフェラチオに[r]
            はじめてのゴブロリンは耐えきれない[p]

            #goblin
            ひっん[p]
            はひぃいぃ[p]
            だめ[p]
            だめ・・・[p]
            そこダメ[p]
            そんなにしちゃ・・[p]
            だめぇぇえええ・・[p]
            
            #
            イラマチオをされているゴブロリンの方が[r]
            激しい攻めに歯を食いしばって耐える[p]

        [case is=6]
            #
            ルルはゴブロリンの小さいペニスに、唾液をいっぱいつける[p]

            [free name="cut-in" layer="0"]
            [wait time="100"]
            [image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_attack6.webp" width="600" wait="false"]
            [wait time="100"]
            [anim name="cut-in" left="+=850" effect="jswing" time="500"] 
            [wa]
            [l]

            #ruru
            ふぅ[p]
            #
            ルルの優しい息に、包皮から剥きだしにされた[l][r]
            ゴブロリンの亀頭に吐息がかかる[p]
            #goblin
            はぅん[l][r]
            おちんちんが風邪ひいちゃうよ[p]
            #ruru
            じゃぁ温めてあげる[p]
            #
            ぱくんとルルのちいさな口に[l][r]
            ゴブロリンのギンギンに勃起してるにもかかわらず小さいペニスを口に含む[p]
            #goblin
            熱い・・ルルちゃんの口。[l][r]
            熱いよぉ[p]
            #
            寒暖の攻めに、ゴブロリンが身じろぐ[l][r]
            さらに、ルルは喉の奥まで、小さいゴブロリンのペニスを飲み込む。[p]
            #ruru
            悪いロリコンさんは、おくちで果てさせちゃうの[p]
            #
            かろうじてルルの喉チンコあたりまでしか届かない、短小なゴブロリンのペニス[l][r]
            喉をならしながら、ルルが奥までのみ込もうとする[p]
            #ruru
            ぐぽ・・ぐぽ・・・[p]
            #goblin
            ルルちゃんの喉マンコ最高だよ・・[l][r]
            飲まれる・・・ボクの精子全部飲んでほしい・・・[p]
        [case]

        [endswitch]
    [eval exp="tf.goblin.HP=tf.goblin.HP-tf.ruru_damege_result"]
    [value_progressbar name="goblin_hp" value=&tf.goblin.HP time=500]
    [if exp="tf.goblin.HP <= 0"]
    [image name="goblin_face" layer="1" x="50" y="140" width="100" height="100" storage="chara/goblin/goblin_face2.webp"]
        やったゴブロリンに勝った[p][p]
        [jump target="*ruru_win"]
    [endif]
[endif]

[jump target=*main_battle]


;=============================================

*ruru_lose

;顔グラフィックと体力バーを消す
[free name="ruru_face" layer="1"]
[free_progressbar name="ruru_hp"]
[free name="goblin_face" layer="1"]
[free_progressbar name="goblin_hp"]
[freeimage layer="2"]

;ルル潮をふく射精
[free name="cut-in" layer="0"]
[wait time="100"]
[image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_lose.webp" width="800" wait="false"]
[wait time="100"]
[anim name="cut-in" left="+=850" effect="jswing" time="500"] 
[wa]
[l]

#ruru
いくぅ[p]
ルルいっちゃう・・・[p]
#
ゴブロリンの攻めにさすがのルルも絶頂を迎えてしまう[p]
無意識にルルの尻尾が激しく左右にゆれ[l][r]
大量の愛液がマンコから飛び散る[p]
俗にいう潮吹きのような快感がルルの体を襲う[p]

#goblin
やった！[l][r]
ボクのテクニックでルルちゃんをイカれた[p]

#ruru
はひぅん・・・・[l][r]
イカされちゃった・・・[p]

#
ルルは肩で息をしながら、全身を襲う快感の波に気持ちを落ち着かせようとする[p]

#goblin
約束どおり、ボクと交尾してね。[p]

#
こんなひ弱なゴブリンにイカされて、すこし不本意なルル[l][r]
しかし、交尾は嫌いではないので、[l][r]
素直にゴブロリンの要求に従うことにする。[p]

#ruru
んー[l][r]
しょうがにゃいにゃぁ[p]

[jump target="*ruru_sex"]

;---------------------------------------------

*ruru_win

;顔グラフィックと体力バーを消す
[free name="ruru_face" layer="1"]
[free_progressbar name="ruru_hp"]
[free name="goblin_face" layer="1"]
[free_progressbar name="goblin_hp"]
[freeimage layer="2"]

;ゴブロリン射精
[free name="cut-in" layer="0"]
[wait time="100"]
[image layer="0" visible="true" name="cut-in" left="-450" y="100" storage="scene3/goblin_ejaculation.webp" width="600" wait="false"]
[wait time="100"]
[anim name="cut-in" left="+=850" effect="jswing" time="500"] 
[wa]
[l]

#goblin
いくぅ・・・[p]
出る！出るう[p]
#
ゴブロリンの小さいペニスから、大量の精液が発射される。[l][r]
たちまち、公衆浴場に精液の臭いで充満する。[p]
ルルは口で受け止めていたが喉から逆量して鼻からも垂れてくる。[p]

#ruru
けほ、けほ、けほ[l][r]
この勝負、ルルの勝ち[p]

#
ルルは勝ち誇ったようにＶサインをする。[p]
これだけ出してまだ、射精したりないのか、[l][r]
ゴブロリンはモジモジしている[p]

#goblin
えっと・・・[l][r]
あのぉ・・・[p]
・・・・・[l][r]
・・・・[l][r]
・・・[p]

[free name="cut-in" layer="0"]
[wait time="100"]
[image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/goblin_dogeza.webp" width="500" wait="false"]
[wait time="100"]
[anim name="cut-in" left="+=1000" effect="jswing" time="500"] 
[wa]
[l]

#goblin
お願い！一生のお願い！[l][r]
おくちだけでは我慢できないんだ！[l][r]
ほ、本番行為をさせてくださいっ！[p]

#
なんとゴブロリンは、負けたにもかかわらず[l][r]
ずうずうしくも、ルルに土下座して、本番行為を求めてくる[p]

[wait time="100"]
[image layer="0" visible="true" name="cut-in2" left="-550" y="0" storage="scene3/ruru_honor.webp" width="380" wait="false"]
[wait time="100"]
[anim name="cut-in2" left="+=850" effect="jswing" time="500"] 
[wa]
[l]

#ruru
ルルに勝ったら交尾するって話だったよ？[l][r]
ゴブリンくん、負けたよ？[p]
こんなに射精して、まだ射精したりないの？[p]

#
口元から白濁液を少しこぼしてきょとんと首を傾げる[l][r]
正直、ルルはまだイッてないので、[l][r]
少し欲求不満でもある・・・・[p]

#goblin
ボク、女の子のえっちな絵を描くのが趣味なんだけど[l][r]
いままでずっと家で引きこもってたから、本当の女の子とエッチしたことないんだ・・・[p]
さらに、ボクは小さい子しか欲情できない性癖なんだ。[l][r]
これは、いろんな治療をしてきたけど治すことができない重い病気なんだ[p]
このままだと、ずっと童貞のまま一生を終えることになる。[p]
お願い[l][r]
一生のお願い[p]
ボクと交尾してほしいんだ。[p]
このチャンスを逃すとボクは死ぬまで童貞のままだ[l][r]
何でも言うことを聞くから[l][r]
ボクと一度でいいから交尾してほしい。[p]

#
公衆浴場でなりふりかまわず、[l][r]
幼女の足元で全裸で土下座して懇願するゴブロリン[p]
ひ弱そうな体だけど、先ほどの精液の量からすると[l][r]
相当絶倫なんだろと想像する。[p]
そして、幼女に対する怖いまでの並外れた熱意を感じる。[l][r]
ルルも交尾は嫌いではないので、素直にゴブロリンの要求に従うことにする。[p]

#ruru
んー[l][r]
しょうがにゃいにゃぁ[p]
その代わり、次あう時までに強くなっててね[p]

#goblin
ありがとう、ありがとう！[l][r]
ルルちゃんはボクの女神様だ！[p]
この恩は一生忘れないよ。[p]

#
ゴブロリンは自分の精液まみれになったルルを[l][r]
抱き上げで、おもいっきりハグする[p]

#ruru
く、くるしい・・・[p]

#goblin
こめんごめん・・・[l][r]
これでボクも童貞を卒業できると思うと[l][r]
つい嬉しくて・・・[p]

;===================================

*ruru_sex

#
こうして、ルルとゴブロリンの公衆浴場での第二ラウンドが始まる。[p]
ルルは床に四つん這いになりゴブロリンにむけてお尻を向ける。[l][r]

[free name="cut-in" layer="0"]
[free name="cut-in2" layer="0"]
[wait time="100"]
[image layer="0" visible="true" name="cut-in" left="-450" y="160" storage="scene3/ruru_sex1.webp" width="600" wait="false"]
[wait time="100"]
[anim name="cut-in" left="+=850" effect="jswing" time="500"] 
[wa]
[l]

#goblin
・・・・[p]

#
見とれるゴブロリン[l][r]
カワイイお尻をよく見えるように、さらに高くあげる。[p]
ぴったり閉じたスジとお尻の穴まで、まるみえになる[l][r]
そして尻尾が誘うように左右にゆらゆら動く[p]

#ruru
ねえ、この体制、ちょと苦しいから[l][r]
早く入れて・・・[p]

#goblin
ごくり・・[p]

#
うつ伏せになって、浮かしたルルの尻に、[l][r]
ゴブロリンが、ちいさいちんちんをあてがう[p]

;ゴブロリンのバック
[wait time="100"]
[image layer="0" visible="true" name="cut-in2" left="1000" y="0" storage="scene3/goblin_sex1.webp" width="350" wait="false"]
[wait time="100"]
[anim name="cut-in2" left="-=280" effect="jswing" time="500"] 
[wa]
[l]


#goblin
ここかな・・[l][r]
いや、ここかな・・[p]

#
ぬるぬるになった先端をぐりぐりとクリトリスあたりに押し当ててが[l][r]
膣の位置が分からない。[p]
つるっとすべてしまい、ルルのお尻の穴に入ろうとする[p]

#ruru
やぁん、そこお尻の穴・・・[l][r]
そっちでもできるけど、最初はオマンコからね[p]

#
ルルは剥けてないゴブロリンのちんちんを、やさしく摘まんで[l][r]
ゆっくりと自分のマンコにあてがう[p]

#ruru
もう少し下のほうだよ[l][r]
焦らなくてもルルは逃げたりしないよ[p]

#
生れてはじめてのゴブロリンにたいして[l][r]
ルルは何度も経験している余裕を見せる。[p]

[if exp="tf.goblin.HP <= 0"]
完全に幼女にリードされている状態だが[l][r]
土下座した時点でゴブロリンの男のプライドは[l][r]
すでに消滅してしまっている[p]
[else]
完全に幼女にリードされている状態だ。[p]
[endif]

ゴブロリンは女の子の膣の位置が[l][r]
分からなかった恥ずかしさに耳まで真っ赤になるが[l][r]
こんどはぴっちりと閉じたルルの膣の入口に挿入する[p]

#goblin
は、、はいったぁ[l][r]
あたたかい・・・[p]
ルルちゃんの膣内・・・[l][r]
あたたかいよ・・・[p]
お風呂の中よりも、[l][r]
あたたかい・・[p]

#
くちゅっという音とともに、[l][r]
小さいペニスと小さいマンコが一つになる[p]

#ruru
あふぅん[p]

#goblin
あふぅん[p]

#
同時に、「あふぅん」という声が漏れる。[p]

#goblin
ちなみに、ルルちゃんって今何歳？[p]

#ruru
んん…数えてないけど…多分、７つか８つぐらい？[l][r]
振り向きながら、腰をゆっくり前後に動かしてルルが答える[p]

#goblin
ひぃ 一桁？！[l][r]

#
かなり興奮気味に超えが裏返るゴブロリン[p]
必死に腰を前後に動かしながら、驚いた表情を隠す[p]

#goblin
ぼ、ぼくこう見えても、今年で42歳[l][r]
ロリしかエッチしないと誓ってずっと童貞をまもってきたんだ・・・[p]

#ruru
んん・・・[l][r]
そうなんだ。[l][r]
ゴブリンは見た目でわからないものね[p]

#
ついに本番ができるゴブロリン[l][r]
ルルの後ろに回りこんで、バックの体制から腰を密着する[p]

#goblin
はじめての相手は一桁台と心にきめてたんだ・・・[p]

#
惜しげもなく、かなり危険な考えを打ち明ける[p]

#ruru
そんなこと、ルル以外の前じゃ言わない方がいいよ。[l][r]
ぜったい怪しい人って思われるよ[p]

#
ルルに危険人物だと指摘されて[l][r]
ぐうの根もでず、言い返せないゴブロリン[l][r]
はやる気持ちをおさえながら、自分の皮を被った息子をあてがう。[p]

[free name="cut-in" layer="0"]
[free name="cut-in2" layer="0"]
[wait time="100"]
[image layer="0" visible="true" name="cut-in" left="-450" y="10" storage="scene3/ruru_sex2.webp" width="800" wait="false"]
[wait time="100"]
[anim name="cut-in" left="+=850" effect="jswing" time="500"] 
[wa]
[l]

#
ゴブロリンは、はじめて感じる膣の感覚に[l][r]
とろけそうになるのを必死に堪えて[l][r]
狂ったように腰を振る[p]

#goblin
はぁはぁ[l][r]
はぁはぁ・・[p]
えいえいえいえい[l][r]
はぁはぁ・・[p]

#ruru
もっと・・ちからを抜いて[l][r]
ルルといっしょにタイミングを合わせて・・・[p]
いち・に[l][r]
いち・に[p]

#
幼女にセックスのリードをされるものの[l][r]
ゴブロリンもだんだん要領を得たのか[l][r]
腰の動きがリズミカルになってくる[p]

#goblin
幼女・幼女・ロリ・ロリ、しゅっぽしゅっぽ[l][r]
幼女・幼女・ロリ・ロリ、しゅっぽしゅっぽ[p]
幼女・幼女・ロリ・ロリ、しゅっぽしゅっぽ[l][r]
幼女・幼女・一桁幼女 ぱんぱんぱんぱん[p]

#
念願の幼女とのセックスのうれしさに[l][r]
ゴブリンの腰が止まらない・・[p]

#ruru
あんっ・・・[l][r]
はぁん・・・激しいぃぃ！[p]

#
荒々しく挿入してくるゴブリンのチンポを幼い体でめいっぱいに受け止めるルル[p]
目を丸くして喘ぎ声を漏らす。[p]
ルルも先ほどの、ご奉仕勝負で、限界近くまで責められたせいで[l][r]
感情はすでに高まっており、気をぬくとイキそうになる。[p]

#ruru
あん・・・・[l][r]
きもちぃぃ・・・[l][r]
もっと奥まできて[p]

#
ルルの幼い膣はオスの精液を搾り取るように伸縮を繰り返し、締め付けるがキツくなる[p]

#goblin
逝っちゃえ、逝っちゃえ[l][r]
幼女マンコ、逝っちゃえ[l][r]
ぱんぱんぱんぱん[p]
この動きをゲームで表現するんだ・・[l][r]
ぱんぱんぱんぱん[p]

#ruru
[font size=40 bold=true color="#FF0000"]
んっ、はぅ・・い、くっ・・・！！[p]
[resetfont]
[quake count=5 time=300 hmax=20]

#
ルルの尻尾がピンと立って、全身が小刻みに震える。[l][r]
風呂場の床に愛液をこぼしながら[l][r]
絶頂するケモミミ幼女[p]

#goblin
ぼ、ぼくも逝くぅ・・・[l][r]
お腹の中にでりゅぅ[p]
[font size=40 bold=true color="#FF0000"]
どぴゅどぴゅ[p]
[resetfont]
[quake count=5 time=300 hmax=20]

;前のカットインの非表示にする
[free name="cut-in" layer="0"]
[free name="cut-in2" layer="0"]

#
二人が同時に果てたそのとき[p]

;メイド鳥さん登場
[chara_show  name="maidry" zindex=3 reflect=true time=1000 wait=false]
[chara_move name="maidry" left="50" effect="jswing" width="300" top="-=165"]

#maidry
あーー！[l][r]
きみたち！[p]
こんなところでエッチしてる[l][r]
お湯が汚れるからこまるんだよなーー[p]

#
お風呂を掃除するためにやってきたメイド鳥[l][r]
さすがに公衆浴場で大ぴらにエッチしたとあっては看過できなくて[l][r]
二人はこっぴどく怒られてしまいましたとさ[p]

そうこうしているうちに、油壺亭の夜はふけていくのでした・・・[p]

・[l][r]
・・[l][r]
・・・[p]
DEMO版はここまでです[l][r]
製品版が完成するまでお待ちください[p]
[p]
タイトルに戻ります[p]

;DEMO版終了
[chara_hide_all]
[freeimage layer="0"]
[cm]
[clearfix]
[start_keyconfig]
@layopt layer=message0 visible=false

@jump storage="title.ks"


;初めての宿屋の夜ジャンプする
;@jump storage="scene4.ks"
