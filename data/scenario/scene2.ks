;シーン2 油壷亭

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
懐が温かくなったこともあり、ルルの気分は自然と高まっていく。[p]
ふと空を見上げると、もう夕暮れになってる。[p]

#ruru
なんだかもう夕方になっちゃった[p]

#
このまま自分の巣に帰るには遅くなりそうだ。[r]
ルルは、やむを得ずここ、レインキープ街で宿屋を探すことにする。[p]

しばらく街をあるくと、目の前に大きな看板があった[p]
[font size=40]「油壺亭」[resetfont][r]
冒険者が集まる有名な宿屋である[p]

#ruru
「油壺亭」って以前に食事がおいしいって[r]
聞いたことがあるけどどんなのかな・・[p]

#
ルルはちいさな手で油壺亭の扉を開けた。[p]

;宿屋BGM
[playbgm storage="maou_bgm_acoustic46.mp3" volume=15 restart=true]

;宿屋背景
[bg storage="inn.webp" time="500"]
[wait time="10"]

;ルル正面
[chara_mod name="ruru" face="standing1" time=0]

#
そこは、カウンター席が5つ、[r]
テーブル席が3つ[p]
中くらいの酒場になっていた。[p]
テーブルは複数の冒険者たちでいっぱいだった[p]
女性店員がルルが入ってきたのに気づいて声をかけた[p]

[chara_show name="melsina" zindex=2 time=1000 wait=false]
[wait time="100"]

#melsina
いらっしゃい[l][r]
席はいっぱいだけど、カウンターなら空いてるよ[p]

#
女性店員はカンターの奥から料理を手際よく運んでいる[l][r]
料理といっしょに大きな胸が、ぷるんぷんと弾む[p]

#ruru
・・・おっきい・・・[p]
#
ルルは女性店員の豊満な実った胸と自分のぺったんこな胸を見比べて[l][r]
溜息を漏らしつつカウンター席の空いている席にちょこんと座る。[p]
女性店員は、ふりかえらずに、食事を他の冒険者のテーブルに並べている[p]
しばらくして、女性がカウンターにもどってきた[p]

[chara_mod name="melsina" face="nomal" time=200]

#melsina
あら、小さい冒険者さんね。[p]
私の名前はメルシナ[p]
お嬢ちゃんは一人だけ？[p]

#ruru
ルルは「小猛獣のルル」って呼ばれてる。[p]
今日はルル一人だけ・・・[p]

#
ルルはとても猛獣には見えない静かな態度で受け答えする[p]
ルルの回答にメルシナは微笑んで[r]
メニューの書かれた木の板をもってきた[p]

#melsina
そっかぁ～、猛獣なんだ・・・[l][r]
料理はどれも1GPだよ[p]

#
メルシナはそう言うとカウンターに出来た料理のメニューを置いた[l][r]
メニューには以下の4品がかかれていた[p]
・子牛のスープとパン[l][r]
・茹でたパスタとエビの料理[l][r]
・キノコと野菜の精力鍋[p]
・鶏肉の串焼きとビール[p]

#melsina
えっと「キノコと野菜の精力鍋」はあいにく材料をきらしちゃってね[p]
他の料理ならすぐに出せるよ[p]

*food_select
#
どの料理を選ぶ？[l][r]
[glink color="btn_06_blue" horizontal=left text="子牛のスープとパン" target="*food1"]
[glink color="btn_06_blue" horizontal=left text="茹でたパスタとエビの料理" target="*food2"]
[glink color="btn_06_blue" horizontal=left text="キノコと野菜の精力鍋" target="*food3"]
[glink color="btn_06_blue" horizontal=left text="鶏肉の唐揚げとビール" target="*food4"]

[s]

*food1
    #ruru
    肉料理をください。[p]
    #melsina
    子牛のスープとパンだね[p]
    #
    ルルはまだ文字が良く読めなかった。[p]
    #ruru
    ん～[l][r]
    それでお願い。[p]
    [jump target="*food_ordered"]

*food2
    #ruru
    これをください。[p]
    #melsina
    茹でたパスタとエビの料理だね[p]
    #
    ルルはまだ文字が良く読めなかった。[p]
    #ruru
    うん。[l][r]
    それをお願い。[p]
    [jump target="*food_ordered"]
*food3
    #ruru
    これをください。[p]
    #melsina
    キノコと野菜の精力鍋かぁ[l][r]
    ごめんね。[p]
    今、ちょうど材料を切らしちゃってて[l][r]
    悪いけど、他の料理を選んでね。[p]
    ・・・・[p]
    そうそう、よかったら、材料のキノコ採取の依頼が出てるから[r][l]
    キミのような可愛い子が受けてくれるとうれしいな[p]
    仕事内容は壁に貼ってるのでよかったらみてね[p]
    #ruru
    ん～[l][r]
    わかった・・・[p]
    [jump target="*food_select"]
*food4
    #ruru
    これをください。[p]
    #melsina
    鶏肉の唐揚げとビールだね[l][r]
    キミ、ちいさいけどビールは飲める？[p]
    #ruru
    ん～[l][r]
    お酒はいいです。唐揚げだけください。[p]
    #
    ルルはまだ文字が良く読めなかった。[p]
    #melsina
    じゃあ、ビールなしで、唐揚げを少し多めにもってきてあげるよ[p]
    [jump target="*food_ordered"]

*food_ordered

#melsina
あと、宿といっしょなら合わせて2GPだよ、夜も遅いし泊っていく？[p]

#ruru
うん[l][r]
今晩の宿もお願いします。[p]
#
ルルは胸の革巻きから金貨2枚を出してカウンターに置く。[p]

[chara_mod name="ruru" face="get_mony" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]

#melsina
私はこの油壷亭の女将のメルシナよ。[p]
よろしくね[p]

[chara_hide name="melsina"]

#
料理がくるまで、ルルは店内を見渡す。[p]
カウンターの横から2階に登る階段が見える。[p]
階段にはカーテンがかかっているがおそらく、その先が宿屋になっているのだろう。[p]
店のカウンターから見て左の壁に冒険の依頼書が貼っている。[p]

[chara_mod name="ruru" face="standing2" time=200]

#
ルルはカウンター席から降りて、[l][r]
てこてこ歩いて壁ぎわの依頼書に目を通す。[p]
依頼はなにやら絵と文字で説明が書いてあるのだが[l][r]
あまり字を読めなくて苦戦する[p]

#ruru
んん・・・んんん・・・[l][r]
ごめんなさい。[p]
これ、なんという仕事なの？[p]
#
しばらく文字とにらめっこしてたルルは[r]
さじを投げて依頼書に指を指しながらメルシナに内容を尋ねる。[p]

[chara_show name="melsina" face="nomal" zindex=2 time=1000 wait=false]

#melsina
ああ、冒険者の依頼をうけてくれるんだね。[l][r]
助かるよ[p]
依頼は２つあるんだけど既に魔物討伐は他の冒険者が依頼をうけちゃっててね[p]

#
冒険依頼の掲示板に書かれている内容は以下の２つだった。[p]
・魔物討伐    12GP [r][l] 
⠀⠀【対応中のため募集終了】  [p]

・キノコ採取(急務) 出来高制 [r][l]
⠀⠀希少キノコ⠀⠀1本につき 1GP[r]
⠀⠀通常のキノコ⠀⠀1本につき 0.5GP[p]

#melsina
残ってるのはキノコの採取だけなんだ[p]
でもうちの店の自慢の「キノコと野菜の精力鍋」[r]
を作るにはキノコが不可欠でね。[p]
ぜひとも、キノコをいっぱい採取してきてほしいんだ[p]

[chara_mod name="melsina" face="food" time=200]

#
そういいながらメルシナは注文の料理を[r]
カウンターに置いてルルに手招きをする[p]

#melsina
どうぞ、料理ができたよ。[p]
あったかいうちにお食べ[r]
たべながら質問してもいいよ[p]

[chara_mod name="ruru" face="standing1" time=200]

# 
ルルはカウンター席に戻って、[r]
パンをスープに浸してからがぶりつく。[p]

[chara_mod name="melsina" face="nomal" time=200]
[chara_mod name="ruru" face="eat" time=200]

#ruru
ん・・・[l][r]
狩りは、得意。[l][r]
動物も、キノコも・・・[p]
欲しいキノコって、どんなの？[p]

#melsina
そーだーねー キノコっていっても多少抵抗するんだ。[p]
でも移動は遅いから駆け出しの冒険者にはもってこいの相手だよ。[p]
この時期のなべ料理にはかかせないキノコは需要があってね[p]
胞子で多少服が汚れることはあるけど、今の時期はキノコの相場が高くて[l][r]
割りと良いお金になるんだよ[p]
見つけ方次第ではキノコが群生しているところがあるから[l][r]
そういった箇所をみつければ一気に収穫できるよ[p]

キノコ採取は冒険者ギルドじゃなくて[l][r]
うちのお店の油壺亭からの依頼なんだ。[l][r]
[p]
油壺亭は駆け出しの冒険者の育成所も兼ねててね。[p]
あとで、君が冒険者としての素質がどれくらいか今夜相談にのってあげるよ。[p]

#
メルシナは新米の冒険者が増えたのがうれしいのか[l][r]
ニコニコしながらルルにこのキノコ採取の仕事を説明する[p]

#melsina
説明は以上かな[l][r]
あ、そうそう、報酬の件ね[p]
希少キノコ1本につき  1GP[l][r]
通常のキノコ1本につき   0.5GP[p]
取れただけ、キミの収入だよ、出来高制っていうのかな、[p]
どうかな？[l][r]
やってもらえるかな？[p]

#
ルルは話を聞きながら料理をあっという間に食らいつくす。[l][r]
スープで胃に流し込むかのように勢いよく飲む。[p]

[chara_mod name="ruru" face="standing1" time=0]

#ruru
ん、いいよ。[l][r]
ルル、手が空いてるし。[l][r]
採取するキノコの絵とか、あるの？[p]

#melsina
ありがとう！[l][r]
助かるよ[l][r]
キノコの絵かぁ・・[p]

#
そういうと、メルシナはごそごそと資料を取り出す[l][r]
その資料は、なにやら卑猥なもにも見えるが手書きでよくわからない[p]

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
東の豊穣門を通って街の外に出て4時間もあるくと北側に森がひろがってるんだ。[l][r]
その森を１時間ほど奥に進むとだんだんと湿地帯になってくる[p]
そのあたりがキノコの群生地だよ[p]

キノコのボスのマイコノイドとか[l][r]
たまにオークとかもいるから気を付けてね[l][r]
そういうと、ポケットからなにやら魔法の石をとりだした[p]

;メルシナ 魔法の方位磁石を取り出す
[chara_mod name="melsina" face="item" time=200]

これは「魔法の方位磁石」この油壷亭の位置をずっとしめしているよ[p]
もしも迷子になってかえれなくなったら[l][r]
この石をにぎって刺す方角にすすめばここにもどってこれるよ[p]

#ruru
便利そう。[l][r]
ありがとう。[p]

#
ぺこりと頭を下げて魔法の方位磁石を預かる。[l][r]
ルルはいつものように、器用に胸布の内側にそれをしまいこむ[p]

[chara_mod name="ruru" face="get_mony" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]
[chara_mod name="melsina" face="nomal" time=200]

#melsina
あ、「魔法の方位磁石」は油壺亭の備品なんで貸出になるけどいいかな？[p]
貸出の料金はかからないけど、無くしちゃっうと 3GP 払ってもらうことになるけどごめんね[p]
無事もどってこれたら返してくれるだけでいいよ。[p]
その時に、キノコの報酬と相殺ってことで、いいかな[p]

#
スープの残りを一気に飲み込んで、うなづく[p]

[chara_mod name="ruru" face="eat" time=200]
[p]
[chara_mod name="ruru" face="standing1" time=200]

#ruru
ごちそうさま。それじゃ、すぐ出発する。[p]

#melsina
あ、まって！もう夜なので森の中で迷子になる可能性があるし[l][r]
オークが徘徊しててあぶないよ。[p]
せっかく宿屋も払ったんだから、うちで一晩とまって[l][r]
明日の朝早くに出発したほうがいいよー[p]

#ruru
そういえば、そうだった[l][r]
窓の外を見てメルシナの言い分に納得して頷く。[p]
そもそも今日のうちに野営地に戻りそうにないから[l][r]
宿を探していたんだった。[p]

#melsina
じゃあ、明日の早朝。[l][r]
よろしくね。[p]
#
そういうと、メルシナは他のお客に呼ばれて別のテーブル席に移動していった。[p]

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
せっかく、宿代にお風呂もふくまれてるので[l][r]
部屋で休む前にお風呂にはいってこよっかな・・・[p]

#
野生で生活するルルにとって、暖かいお湯につかるのは[l][r]
めったにないことであった。[l][r]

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

また、万が一自分より強い男に力づくで交尾されるような事になっても[l][r]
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
