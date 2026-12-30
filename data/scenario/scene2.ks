;シーン2 油壺亭

*start
[cm  ]
[clearfix]
[start_keyconfig]

[bg storage="city2.webp" time="100"]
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
[chara_new  name="ruru"  storage="chara/ruru/ruru_walk.webp" jname="ルル" width=320 ]
;キャラクターの表情
[chara_face name="ruru" face="standing1" storage="chara/ruru/ruru_standing1.webp"]
[chara_face name="ruru" face="standing2" storage="chara/ruru/ruru_standing2.webp"]
[chara_face name="ruru" face="get_mony"  storage="chara/ruru/ruru_getmony.webp"]
[chara_face name="ruru" face="eat"       storage="chara/ruru/ruru_eat.webp"]
[chara_face name="ruru" face="eat2"      storage="chara/ruru/ruru_eat2.webp"]

;油壷亭メルシナ
[chara_new  name="melsina"  storage="chara/melsina/melsina03.webp" jname="メルシナ" width=400 ]
;キャラクターの表情
[chara_face name="melsina" face="nomal" storage="chara/melsina/melsina01.webp"]
[chara_face name="melsina" face="beer"  storage="chara/melsina/melsina02.webp"]
[chara_face name="melsina" face="food"  storage="chara/melsina/melsina03.webp"]
[chara_face name="melsina" face="item"  storage="chara/melsina/melsina04.webp"]

;メイド鳥さん(メイドリー)
[chara_new  name="maidry"  storage="chara/maidry/maidry_hello.webp" jname="メイド鳥" width=400 ]
;キャラクターの表情
[chara_face name="maidry" face="nomal" storage="chara/maidry/maidry01.webp"]
[chara_face name="maidry" face="beer"  storage="chara/maidry/maidry02.webp"]
[chara_face name="maidry" face="food"  storage="chara/maidry/maidry03.webp"]


;ルル登場
[chara_show  name="ruru" zindex=3 time=3000 wait=false]


*introduction

;声のSE
;ナレーション
[popopo volume="0"]
;ルル
[popopo frequency="G+" volume="&sf.sound_on==true?30:0" chara="ruru"]
;メルシナ
[popopo frequency="D" volume="&sf.sound_on==true?30:0" chara="melsina"]
;メイド鳥
[popopo frequency="E" volume="&sf.sound_on==true?30:0" chara="maidry"]


#
獲物は予想以上の高値で売れた。[l][r]
懐が温かくなり、ルルの足取りも自然と軽くなる。[p]
ふと空を見上げると、もう夕暮れになっていた。[p]

#ruru
いつのまにか、もう夕方になっちゃった・・・[p]

#
今から自分の巣に帰ると、遅くなりそうだ。[r]
ルルはやむを得ず、レインキープの街で宿屋を探すことにする。[p]

しばらく街を歩くと、大きな看板が見えてきた。[p]
[font size=40]「油壺亭」[resetfont][r]
冒険者が集まる有名な宿屋である。[p]

#ruru
ここが「油壺亭」・・・[r]
ごはんがおいしいって聞いたけど、どんなのかな・・・[p]


#
ルルはちいさな手で、油壺亭の扉を開けた。[p]

;宿屋BGM
[playbgm storage="maou_bgm_acoustic46.mp3" volume=15 restart=true]

;宿屋背景
[bg storage="inn.webp" time="500"]
[wait time="10"]

;ルル正面
[chara_mod name="ruru" face="standing1" time=0]

#
そこには、カウンター席が5つ、テーブル席が3つの、[r]
ほどよい広さの酒場になっていた。[p]
テーブルは冒険者たちでいっぱいだ。[p]
ルルが入ってきたのに気づいて、[r]
女性店員が声をかけてきた。[p]

[chara_show name="melsina" zindex=2 time=1000 wait=false]
[wait time="100"]

#melsina
いらっしゃい。[l][r]
席はいっぱいだけど、カウンターなら空いてるよ。[p]

#
女性店員は、カウンターの奥から手際よく料理を運んでいる。[l][r]
料理といっしょに大きな胸が、ぷるんぷんと弾む[p]
両手に大皿をいくつも載せているのに、足取りは軽い。[p]

#ruru
・・・すごい・・・[p]

#
ルルは湯気の立つ料理を目で追いながら、[l][r]
女性店員の豊満な実った胸と自分のぺったんこな胸を見比べて[l][r]
空いているカウンター席にちょこんと座る。[p]
女性店員は休む間もなく、冒険者たちのテーブルに料理を並べていく。[p]
しばらくして、女性店員がカウンターに戻ってきた。[p]

[chara_mod name="melsina" face="nomal" time=200]

#melsina
あら、小さい冒険者さんね。[p]
私の名前はメルシナ[p]
お嬢ちゃんは一人だけ？[p]

#ruru
ルルは「小猛獣のルル」って呼ばれてる。[p]
今日はルル一人だけ・・・[p]

#
猛獣とはとても思えない、おとなしい受け答えだった。[p]
その返事にメルシナは微笑んで、[r]
メニューの書かれた木の板を持ってきた。[p]

#melsina
そっかぁ～、猛獣なんだ・・・[l][r]
料理はどれも1GPだよ。[p]
#
メルシナはそう言うと、木の板をカウンターに置いた。[l][r]
そこには、4つの料理が書かれていた。[p]
・子牛のスープとパン[r]
・茹でたパスタとエビの料理[p]
・キノコと野菜の精力鍋[r]
・鶏肉の唐揚げとビール[p]

#melsina
あ、「キノコと野菜の精力鍋」は、[r]
あいにく材料を切らしちゃっててね。[p]
他の料理なら、すぐに出せるよ。[p]

*food_select
#
どの料理を選ぶ？[l][r]
[glink color="btn_06_blue" horizontal=left text="子牛のスープとパン" target="*food1"]
[glink color="btn_06_blue" horizontal=left text="茹でたパスタとエビの料理" target="*food2"]
[glink color="btn_06_blue" horizontal=left text="キノコと野菜の精力鍋" target="*food3"]
[glink color="btn_06_blue" horizontal=left text="鶏肉の唐揚げとビール" target="*food4"]

[s]

#
ルルはまだ、文字がよく読めなかった。[r]
木の板をじっと見つめて、考えこむ。[p]

*food1
    #ruru
    えっと・・・お肉の料理がいいの。[p]
    #melsina
    子牛のスープとパンだね。[p]
    #ruru
    ん～・・・[l][r]
    たぶん、それ。それでお願い。[p]
    [jump target="*food_ordered"]

*food2
    #
    なんとなく気になった文字を、指さしてみる。[p]
    #ruru
    これをください。[p]
    #melsina
    茹でたパスタとエビの料理だね。[p]
    #ruru
    エビ・・・![l][r]
    うん、それをお願い。[p]
    [jump target="*food_ordered"]

*food3
    #ruru
    これをください。[p]
    #melsina
    キノコと野菜の精力鍋かぁ・・・[l][r]
    ごめんね。[p]
    今、ちょうど材料を切らしちゃってて・・・[l][r]
    悪いけど、他の料理を選んでくれるかな？[p]
    ・・・[p]
    そうそう、材料のキノコ採取の依頼が出てるんだ。[l][r]
    キミが受けてくれると、うれしいな。[p]
    くわしいことは壁に貼ってあるから、よかったら見てね。[p]
    #ruru
    ん～・・・[l][r]
    わかった・・・[p]
    [jump target="*food_select"]

*food4
    #ruru
    これをください。[p]
    #melsina
    鶏肉の唐揚げとビールだね。[l][r]
    あ、でもキミにビールはまだ早いか。[p]
    #ruru
    ん～・・・[l][r]
    お酒はいらない。唐揚げだけください。[p]
    #melsina
    じゃあ、ビールなしで、[r]
    唐揚げを少し多めに持ってきてあげるよ。[p]
    [jump target="*food_ordered"]

*food_ordered

#melsina
あと、宿代も入れて、合わせて2GPだよ。[l][r]
もう日も暮れるし、泊まっていく?[p]

#ruru
うん。[l][r]
今晩の宿もお願いします。[p]

#
ルルは胸の袋をずらして金貨を2枚出して、[r]
カウンターにそっと置いた。[p]

[chara_mod name="ruru" face="get_mony" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]

#melsina
私はこの油壺亭の女将、メルシナよ。[l][r]
よろしくね。[p]

#ruru
女将さんだったんだ・・・[p]

#
ルルは少し微笑む[p]

[chara_hide name="melsina"]

#
料理がくるまで、ルルは店内を見渡す。[p]
カウンターの横に、2階へ上る階段が見える。[p]
カーテンがかかっているが、おそらく[r]
その先が客室になっているのだろう。[p]
左手の壁には、冒険の依頼書が貼ってある。[p]

[chara_mod name="ruru" face="standing2" time=200]

#
ルルはカウンター席から降りて、[l][r]
てこてこ歩き、壁ぎわの依頼書に目を通す。[p]
絵と文字で説明が書いてあるのだが、[l][r]
あまり字を読めなくて苦戦する。[p]

#ruru
んん・・・んんん・・・[p]

#
しばらく文字とにらめっこしていたルルは、[r]
さじを投げて、依頼書を指さした。[p]

#ruru
ごめんなさい。[l][r]
これ、なんていうお仕事なの?[p]

[chara_show name="melsina" face="nomal" zindex=2 time=1000 wait=false]

#melsina
ああ、冒険者の依頼を受けてくれるんだね。[l][r]
助かるよ。[p]
依頼は2つあるんだけど、魔物討伐は[r]
もう他の冒険者が受けちゃっててね。[p]

#
依頼書の内容は、次の2つだった。[p]
・魔物討伐 12GP[l][r]
  【受付終了】[p]
・キノコ採取(急募) 出来高制[l][r]
  希少なキノコ 1本につき1GP[r]
  通常のキノコ 1本につき0.5GP[p]

#melsina
残ってるのは、キノコの採取だけなんだ。[p]
うちの自慢の「キノコと野菜の精力鍋」には、[r]
キノコが欠かせなくてね。[p]
ぜひ、いっぱい採ってきてほしいんだ。[p]

[chara_mod name="melsina" face="food" time=200]

#
そう言いながら、メルシナは料理を[r]
カウンターに置いて、ルルに手招きをする。[p]

#melsina
どうぞ、料理ができたよ。[p]
あったかいうちにお食べ。[l][r]
食べながら質問してもいいよ。[p]

[chara_mod name="ruru" face="standing1" time=200]

# 
ルルはカウンター席に戻って、[r]
料理にがぶりつく。[p]

[chara_mod name="melsina" face="nomal" time=200]
[chara_mod name="ruru" face="eat" time=200]

#ruru
ん・・・[l][r]
狩りは、得意。[l][r]
動物も、キノコも・・・[p]
欲しいキノコって、どんなの？[p]

#melsina
そーだねー。[l][r]
キノコっていっても、ちょっと抵抗するんだ。[p]
でも動きは遅いから、駆け出しの冒険者には[r]
もってこいの相手だよ。[p]
胞子で多少服が汚れることはあるけど、[r]
今の時期は鍋料理で需要があってね。[p]
相場が高いから、わりと良いお金になるんだよ。[p]
群生しているところを見つければ、[r]
一気に収穫できるよ。[p]
これは冒険者ギルドじゃなくて、[r]
うちの油壺亭からの依頼なんだ。[p]
うちは駆け出しの冒険者の育成所も兼ねててね。[l][r]
今夜、キミの冒険者としての素質を鑑定してあげちゃうよ。[p]

#
新米の冒険者が増えたのがうれしいのか、[r]
メルシナはニコニコしながら説明する。[p]

#melsina
説明は以上かな。[l][r]
あ、そうそう、報酬の件ね。[p]
依頼書のとおり、採れた分だけキミの収入だよ。[l][r]
出来高制っていうのかな。[p]
通常のキノコ1本につき   0.5GP[p]
希少キノコ1本につき  1GP[l][r]
どうかな?やってもらえる?[p]

#
ルルは話を聞きながら、[r]
料理をあっという間に平らげていた。[p]

[chara_mod name="ruru" face="standing1" time=0]

#ruru
ん、いいよ。[l][r]
ルル、手が空いてるし。[p]
採るキノコの絵とか、ある?[p]

#melsina
ありがとう!助かるよ。[p]
キノコの絵かぁ・・・[p]

#
そう言うと、メルシナはごそごそと資料を取り出した。[p]
その資料は、なにやら卑猥にも見える絵が手書きで描かれていた。[p]

;キノコ表示
[image layer="0" visible="true" name="mushroom" left="-340" y="50" storage="mushroom1.webp" width="300" wait="false"]
[wait time="100"]
[anim name="mushroom" left="+=840" effect="jswing" time="1000"] 
[wa]
[l]

#melsina
えーと、[l][r]
左のイボイボしているのが普通のキノコ[p]
右の白くて皮をか被ってるのが希少キノコ[l][r]
うちらの間ではマツタケってよんでるよ[p]
どちらも、興奮すると胞子を飛ばしてくるから気を付けてね[p]

#ruru
なんでキノコなのに皮を被ってたり、[r]
興奮して胞子をとばしてくるの？[p]

#melsina
不思議だけど、このあたりのキノコはみんなそうなんだよ。[l][r]
群生してて、襲い掛かってくるから、倒しちゃってね。[p]

#ruru
キノコって動いて襲い掛かるんだ・・・[l][r]
冒険者に頼む理由、なんとなくわかった。[p]

#
ルルは首をかしげつつも、顔色をあまり変えない。[l][r]
この世界でオルゴンエネルギーに関わると[l][r]
卑猥な形をしたキノコぐらいでは一々驚いていられないであろう。[p]

;キノコ削除
[free layer="0" name="mushroom"]

#melsina
そうそう、場所も言ってなかったね。[p]
東の豊穣門から街の外に出て、4時間も歩くと、[r]
北側に森が広がってるんだ。[p]
その森を1時間ほど奥に進むと、[r]
だんだん湿地帯になってくる。[p]
そのあたりがキノコの群生地だよ。[p]
キノコのボスのマイコノイドとか、[r]
たまにオークも出るから、気を付けてね。[p]

#
そう言うと、メルシナはポケットから[r]
なにやら魔法の石を取り出した。[p]

;メルシナ 魔法の方位磁石を取り出す
[chara_mod name="melsina" face="item" time=200]

#melsina
これは「魔法の方位磁石」。[l][r]
この油壺亭の位置を、ずっと指しているんだ。[p]
もしも迷子になって帰れなくなったら、[r]
この石をにぎって、指す方角に進んでね。[l][r]
そうすれば、ここに戻ってこられるよ。[p]

#ruru
便利そう。[l][r]
ありがとう。[p]

#
ルルはぺこりと頭を下げて、方位磁石を受け取る。[l][r]
そして、いつものように、胸布の内側に大事そうにしまいこんだ。[p]

[chara_mod name="ruru" face="get_mony" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]
[chara_mod name="melsina" face="nomal" time=200]

#melsina
あ、「魔法の方位磁石」は油壺亭の備品だから、[r]
貸出になるけど、いいかな?[p]
料金はかからないし、無事に戻ってきたら[r]
返してくれるだけでいいよ。[p]
でも、なくしちゃったら3GP。[l][r]
その時は、キノコの報酬から引かせてもらうね。[p]

#
ルルは料理の残りを一気に飲み込んで、うなずく。[p]

[chara_mod name="ruru" face="eat" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]

#ruru
ごちそうさま。[l][r]
それじゃ、すぐ出発する。[p]

#melsina
あ、待って！もう夜だから、森で迷子になっちゃうよ。[l][r]
オークもうろついてて、危ないしね。[p]
せっかく宿代も払ったんだから、今夜は泊まって、[r]
明日の朝早くに出発したほうがいいよー。[p]

#
ルルは窓の外を見て、なるほどとうなずく。[p]

#ruru
そういえば、そうだった・・・[p]

#
今日のうちに巣へ帰れそうにないから、[r]
宿を探していたのだった。[p]

#melsina
じゃあ、明日の早朝。[l][r]
よろしくね。[p]

#
そう言うと、メルシナは他のお客に呼ばれて、[r]
別のテーブルへ向かっていった。[p]

[chara_hide name="melsina"]

[chara_show name="maidry" zindex=4 time=100 wait=false]
[wait time="10"]

#maidry
いらっしゃいませー[p]

#
メルシナと入れ替わるように[l][r]
店の奥から元気な鳥獣人のウェイトレスがでてきた[p]

#maidry
あら！ 新人の冒険者？[l][r]
キミ ちっこくてかわいいねー[p]
私、鳥のビステア(獣人)なんだけど、ハーピーと違って手も使えるんだよ[p]
同じ獣人同士仲良くしようね[p]

#
ルルはメイド鳥の方に振り向いてぺこりと頭を下げる。[p]

#ruru
お世話になります。[p]

[chara_mod name="maidry" face="nomal" time=200]

#
鳥というより、鶏の獣人ぽい。[p]
メイド鳥の太ももは、ムチムチしていて[r]
とてもおいしそうなチキンレッグをしている。[p]

#maidry
うちの油壷亭は、食事もおいしいけど[l][r]
大浴場も自慢なんだよ[p]
混浴だから、男たちが酒をのんでる、いまのうちに[l][r]
ざぶんと汗を流しちゃったほうがいいよ[p]

#
獣人は混浴に対する抵抗は低いみたいた。[l][r]
肌の露出も多いため、羞恥心はあまりないのかもしれない[p]

#maidry
あ、それとこの焼き鳥はメルシナさんからのサービスだって[p]

#
そういうと、鶏肉の串焼を皿に盛ったものをもってくる。[p]

[chara_mod name="maidry" face="food" time=200]

#maidry
いっぱい食べて大きくなってね子猫ちゃん❤[p]

[chara_mod name="maidry" face="nomal" time=200]

#ruru
・・・狼です。[p]

#
ルルは串焼きを頬張りながら答える[p]

[chara_mod name="ruru"   face="eat2" time=200]


#maidry
え！！[l][r]
狼ちゃんだったのかぁ[l][r]
かわいーー[p]
あなたメルシナさんに、かなり気に入られてるみたいよ❤[p]

#
ルルの頭をわしゃわしゃと撫でてメイド鳥は他のお客の方にいってしまった。[p]

[chara_hide name="maidry"]

#maidry
[font size=20]
メルシナさんは根はいい人だけど、若手の冒険者に手をつけることがあるのよね～[p]
[resetfont]

#
他の席に給仕をしながら、メイド鳥が遠くでつぶやくのがかすかに聞こえた。[p]
油壷亭は結構人気の酒場だった、夜もふけてきて、席はほぼ満席になってきている。[p]
メイド鳥が言ったとおり、お店の奥には大浴場になっていた[p]

[chara_mod name="ruru"   face="standing2" time=200]

#ruru
ふーん…[p]

#
メイド鳥のつぶやきに[l][r]
そういえば、人間はメス同士で交尾する事がたまにあると聞いたことある[p]
そんな事を思い返すルルであった[p]

#ruru
宿代に、お風呂も入ってるんだって・・・[l][r]
寝る前に、行ってこよっかな。[p]

#
森で暮らすルルにとって、温かいお湯につかるのは、[r]
めったにないことだった。[p]

[chara_mod name="melsina" face="beer" time=10]
[chara_show name="melsina" zindex=4 time=100 wait=false]
[wait time="10"]

#melsina
うちのお風呂は共同なので男たちがたまにはいってくるわよ[p]
タオルで体をふくだけでよければ、お部屋にお湯を運んであげるよ[p]

[chara_mod name="ruru" face="standing1" time=200]

#ruru
大丈夫！[p]
人間のオスは、怖くない。[l][r]
ルル、久しぶりに風呂に入りたい。[p]

#
[p]
お風呂に浸かるのは、汚れた体をキレイにする[l][r]
またとないチャンスであった。[p]
たとえ、犯されそうになったとしても、[l][r]
しなやかな体の動きで十中八九逃げれる自信がルルにはあった[p]

また、万が一自分より強い男に力づくで交尾されるような事になっても[p]
堕落：【被虐願望】強いオスに無理やりされたい[l][r]
の特性を持つルルにとっては理想のシチュエーションなのであった[p]

#melsina
まあ、こんなちっちゃいこにイタズラするような男の人もいないはずだから、[l]
今の時間なら共同浴場でも大丈夫かもね[p]

#ruru
・・・[p]


[chara_hide name="melsina"]
[chara_hide name="ruru"]

[bg time="3000"  method="crossfade" storage="public_bath.webp"]

#
ルルはお店の奥のお風呂に移動する[p]

;大浴場のシーンにジャンプする
@jump storage="scene3.ks"
