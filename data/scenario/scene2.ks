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

[freeimage layer="0"]

;宿屋のシーンにジャンプする
@jump storage="scene2.ks"


#
★シーン移動　　街

#
思った以上の値段で獲物を売ることができて、喜ぶルル[p]
荷物も軽く、懐も温かかく、気分があがってきた。[p]
ふと空を見上げると、もう夕暮れになってる。[p]
夕飯の時間には少し早いが、このまま自分の巣に帰るには遅くなりそうだ。[p]

#ルル
なんだかもう夕方になっちゃった[p]
このあたりに食事のおいしい宿屋があるって聞いたんだけど・・・[p]

#
やむを得ずルルは街で宿屋を探すことにする。[p]
しばらく街をあるくと、目の前に大きな看板があった「油壺亭」[p]
冒険者が集まる有名な宿屋である[p]

#ルル
あった、ここだ・・[p]

#
どこかで噂をきいていたのか、ルルは油壺亭の扉を開ける[p]


★シーン移動　　酒場の中


#
そこは、カウンター席が5つ、
4人が座れるテーブル席が3つの
中くらいのサイズの酒場になっていた。[p]
カンターの奥の女性が手際よく準備をしており、
ルルが入ってきたのに気づいて声をかける[p]

#?
いらっしゃい
あら、ちいさい冒険者さんね[p]
私の名前はメルシナ[p]
胸の大きな女性はこの宿屋の店主のようでメルシナと名乗った[p]


#ルル
ルルはルル　ノベルゲームに興味がある[p]





#油壷亭メルシナ
いらっしゃい　おちびちゃん
キミも冒険者？



#小猛獣のルル
「うん。小猛獣のルル、って呼ばれてる。」小さいのはともかく、とても猛獣には見えない静かな態度で受け答えする

小猛獣のルル : 「肉料理をください。お酒は、いいんです。」

油壷亭メルシナ : 私はこの油壷亭の女将のメルシナ　よろしくね

GM : 昼食をとるならメニューを見ることができるどれも 1GPだ
　　　子牛のスープとパン
　　　茹でたパスタと近場のエビの料理
　　　鶏肉の串焼きとビール
　　　キノコと野菜の精力なべ

油壷亭メルシナ : お肉料理なら　子牛のスープとパンはどう？


GM : 店内を見まわすと、カウンターの横から2階に登る階段が見える。階段にはカーテンがかかっているが
おそらく、その先が宿屋になっているのだろう。
店のカウンターから見て左の壁には冒険の依頼書が貼っている

小猛獣のルル : 「ん。それでお願い。」と懐から硬貨を出してカウンターに置く。
そして席から降りて、てこてこ壁際に歩き料理が出てくるまでの間に依頼書に目を通す。

見た目の印象通り、あまり字を読めないが…

GM : OK

 GM : 冒険依頼の掲示板には　以下の２つだった、魔物討伐は既に誰かが依頼を受けているようだった
　　　魔物討伐　　　12GP 対応中
キノコ採取(急務) 出来高制　：希少キノコ　1本につき1GP　：　通常のキノコ　1本につき 0.5GP
仕事内容を店長のメルシナに聞いてもいい

 GM : ＠

 小猛獣のルル : 「んん…んんん…ごめんください。これ、なんという仕事なの？」しばらく文字とにらめっこしてから、さじを投げて依頼書に指を指しながらメルシナに内容を尋ねる。

 小猛獣のルル : @

 油壷亭メルシナ : 「ああ、冒険者さんの依頼をうけてくれるんだね。助かるよ」

 油壷亭メルシナ : 「依頼は２つあるんだけど既に魔物討伐は他の冒険者が依頼をうけちゃっててね」

 油壷亭メルシナ : 「残ってるのはキノコの採取だけなんだ」

 油壷亭メルシナ : 「でもうちの店の自慢の　キノコと野菜の精力なべ　を作るにはキノコが不可欠でね。ぜひともいっぱいとってきてほしいんだ」

 GM : そういいながら　メルシナは注文の子牛のスープとパンをカウンターに置いて　ルルに手招きをする

 油壷亭メルシナ : 「どうぞ　料理ができあがったよ」

 油壷亭メルシナ : 「たべながら質問してもいいよ」

 油壷亭メルシナ : ＠

 小猛獣のルル : 席に戻って、パンをスープに浸してからがぶりつく。
「ん。狩りは、得意技。動物も、きのこも。欲しいの、どんなの？」

 小猛獣のルル : @

 油壷亭メルシナ : 「そーだーねー　キノコっていっても多少抵抗するんだ。でも移動は遅いから駆け出しの冒険者にはもってこいの仕事さ」

 油壷亭メルシナ : 「この時期のなべ料理にはかかせない精力のつくキノコの需要が高くてね」

 油壷亭メルシナ : 「多少は服が汚れることはあるけど相場が高くなってるので割りとしては良い仕事になるよ」

 油壷亭メルシナ : 「見つけ方次第ではキノコが群生しているところがあるかおしれないよ。そういった箇所をみつければ一網打尽だ」

 油壷亭メルシナ : 「他の依頼は冒険者ギルドを通じてなんだけど、キノコ採取はうちの油壺亭が依頼しているんだ」

 油壷亭メルシナ : 「油壺亭は駆け出しの冒険者の育成所も兼ねててね。特別に私があとで君が大物になれるかチェックしてあげるよ」

 油壷亭メルシナ : 「そうそう　報酬の件ね」

 油壷亭メルシナ : 希少キノコ　1本につき1GP
通常のキノコ　1本につき 0.5GP

 油壷亭メルシナ : 「取れただけ　キミの収入だ　どうかなやってもらえるかな」

 油壷亭メルシナ : ＠

 小猛獣のルル : 話を聞きながらパンをあっという間に食らいつくし、スープで胃に流し込むかのように勢いよく飲む。
「ん、いいよ。ルル、手が空いてるし。欲しいきのこの絵とか、ある？」

 小猛獣のルル : @

 油壷亭メルシナ : 「ありがとう！　助かるよ　キノコのみわけかただね　わかった」

 GM : そういうと　メルシナはごそごそと資料を取り出す

 GM : なにやら　卑猥なキノコの写し絵をだしてきた

 油壷亭メルシナ : 「えーと　左の赤いのが普通のキノコ」

 油壷亭メルシナ : 「右のしろっぽくて皮をかぶってるのがレアなキノコ　うちらの間ではマツタケってよんでるよ」

 油壷亭メルシナ : 「どちらも群生してて　うごいているから　おいかけてつかまえちゃってね」

 油壷亭メルシナ : @

 小猛獣のルル : 「冒険者に頼む理由、なんとなくわかった。」首をかしげつつも、顔色をあまり変えない。この世界でオルゴンエネルギーに関わると卑猥な形をしたきのこぐらいで一々驚いていられないであろう。

 小猛獣のルル : @

 油壷亭メルシナ : []

 油壷亭メルシナ : 「そうそう、場所も言ってなかったね」

 油壷亭メルシナ : 「東の豊穣門を通って街の外に出て4時間もあるくと北側に森がひろがってるんだ」

 油壷亭メルシナ : 「その森を１時間ほど奥に進むとだんだんと湿地帯になってくる　そのあたりがキノコの群生地だよ」

 油壷亭メルシナ : 「たまにオークとかもいるから気を付けてね」

 油壷亭メルシナ : そういうと　ポケットからなにやら魔法の石をとりだした

 油壷亭メルシナ : 「これは魔法の方位磁石　この油壷亭の位置をずっとしめしているよ」

 油壷亭メルシナ : 「もしも迷子になってかえれなくなったらこの石をにぎって刺す方角にすすめばここにもどってこれるよ」

 GM : 魔法の方位磁石を預かる　記録用紙に記録しておいてください



 油壷亭メルシナ : 「あ、これは貸出になるので、無くしちゃったら３GP払ってもらうことになるけどごめんね」

 油壷亭メルシナ : 「無事もどってこれたら返してくれるだけでいいよ。キノコの報酬も払うよ」

 GM : @

 小猛獣のルル : 「…便利。ありがとう。」ぺこりと頭を下げて磁石を懐にしまい込む。そしてスープの残りを一気に飲み込む。
「ごちそうさま。それじゃ、すぐ出発する。」

 小猛獣のルル : @

 油壷亭メルシナ : 「あ、まってこの時間から行くと森の中で夜中になるので　オークが俳諧しててあぶないよ　よかったらうちで一晩とまって　明日の朝早くに出発したほうがいいよ」

 GM : そうこうしているうちに　お店はお昼すぎになり　客が多くなる

 メイドのメイドリー : 「いらっしゃいませー」店の奥から鳥の獣人のウェイトレスがでてきた

 メイドのメイドリー : 「キミ　ちっこくてかわいいねー　一晩うちでとまっておいでよ　安くしておくよ」

 メイドのメイドリー : 通常２GPのところ　１GPで一晩泊まれるらしい

 メイドのメイドリー : ＠

 小猛獣のルル : 「そういえば、そうだ。」
窓の外を見てメルシナの言い分に納得して頷く。そもそも今日のうちに野営地に戻りそうにないから宿を探していたということを失念した模様。

メイドリーの方に振り向いてぺこりと頭を下げる。「お世話になる。」

それだけ言って宿泊の分のGPを素直に支払う

 小猛獣のルル : @

 メイドのメイドリー : 「まいど！　あ、それとこれは　メルシナさんからのサービスだって」

 メイドのメイドリー : そういうと　鶏肉の串焼　をさらにもったものをもってくる

 メイドのメイドリー : 「いっぱい食べて大きくなってね　子猫ちゃん❤」

 メイドのメイドリー : ＠

 小猛獣のルル : 「…狼です。」でも串焼きを貰ってすぐに頬張る

 小猛獣のルル : @

 メイドのメイドリー : 「え！！　狼ちゃんだったの　かわいーー」

 メイドのメイドリー : 「あなたメルシナさんのも結構きにいられたみたいよ」

 GM : 他にもなにか　メルシナとかメイドリーに質問とかあれば聞いてもいいです

 GM : ＠

 メイドのメイドリー : メルシナさんは根はいい人だけど、若手の冒険者に手をつけることがあるのよね

 GM : 他の席に給仕をしながら、メイドリーが遠くでつぶやくきこえる

 GM : ＠

 GM : 油壷亭は結構人気の酒場だった、昼好きから酒を飲んでる労働者たちもいる

 GM : 席はほぼ満席になってきている

 GM : 奥には共同のお風呂があるみたいで、さっぱりした顔の男たちが風呂からでてきていたりする

 小猛獣のルル : 「ふーん…」メイドリーの呟きを聞くとそういえば、人間はメス同士で交尾する事がたまにあると聞いたことある…と思い返すルルである。

今のところ二人に聞きたいことは、特にはないかな。部屋で休む前に一風呂浴びるのはいいか

 GM : OK

 メイドのメイドリー : []

 メイドのメイドリー : 「お風呂も宿代にふくまれてるので入っていいけど　共同風呂なので男たちがたまにはいってくるわよ」

 メイドのメイドリー : 「お部屋にお湯を運んであげるからタオルで体をふくだけとかでよければ」

 GM : どうしますか？

 GM : ＠

main] 小猛獣のルル : 「人間のオスは、怖くない。風呂に入る。」
冒険者以外の人間に無理やり迫られても十中八九撃破できるし、万が一自分に交尾を強制する相手がいたらそれはそれで…と、被辱願望の「堕落」が疼く。

 小猛獣のルル : @

 メイドのメイドリー : 「まあ、こんなちっちゃいこにイタズラするような男の人もいないはずだから　共同浴場でも大丈夫かもね」

 GM : では、お風呂にはいってから２階の宿にむかいますか？

 小猛獣のルル : ですね

 GM : OK































 小猛獣のルル : 「…おっきい…」女将の姿を見て、自分のぺったんこな胸を見て、溜息を漏らしつつカウンター席を確保する。

 小猛獣のルル : @


[glink  color="blue"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="150"  text="はい。興味あります"  target="*selectinterest"  ]
[glink  color="blue"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="250"  text="興味あります！"  target="*selectinterest"  ]
[glink  color="blue"  storage="scene1.ks"  size="28"  x="360"  width="500"  y="350"  text="どちらかと言うと興味あり"  target="*selectinterest"  ]
[s  ]
*selectinterest
[chara_mod  name="ruru" face="happy"  ]

[chara_mod  name="akane" face="happy"  ]
#あかね
わー。興味あるなんて、嬉しいなー。[p]
#
・・・・・[p]
まぁ、作ってみたい気持ちはあるけど、むずかしいんでしょ？[p]
プログラミングとかやったことないし、、、[p]

[chara_mod name="akane" face="default"]

#あかね
そんな君に、耳寄りな情報があるんだけど[p]
ききたい？　ききたいよね？[p]
#
いや、べつに
#あかね
[cm]
[font size=40]
[delay speed=160]
ティラノスクリプトー[p]
[delay speed=30]
[resetfont]

#
・・・・[p]
#あかね
ティラノスクリプトを使うと、簡単に本格的なノベルゲームが簡単に作れてしまうのよ。[p]
#
へぇー。それはちょっと興味あるね。[p]

[chara_mod  name="akane" face="happy"  ]
#あかね
ほ、ほんと！？[p]
このゲームをプレイするだけで、ティラノスクリプトの機能を確認することができるから[p]
ぜひ、最後までつきあってね[p]

まず、ティラノスクリプトの特徴として[font color="red"]「HTML5」[resetfont]で動作するよ[p]


#
つ、つまり？[p]
#あかね
一度ティラノスクリプトで作ったゲームは多くの環境で動作させることができるってこと！[p]
#
へぇー。それはいいね。[p]
せっかく作ったらたくさんの人に遊んでもらいたいもんね。[p]

#あかね
ウィンドウズ用のPCアプリケーションはもちろん。[p]
マック用のアプリケーションにだって対応するわよ。[p]
あと、HTML5だから、ブラウザゲームとしても発表できるわよ。[p]
ウェブサイトに貼り付けて遊んでもらえるから、気軽にゲームをプレイしてもらうことができるね。[p]
主要なブラウザはすべてサポートしているから、安心してね。[p]
#
やるなぁ。。[p]

でも、最近スマホが復旧してて、僕のサイトにもスマホで訪れる人が増えたんだけど[p]
スマホからは遊べない？[p]

#あかね
ティラノスクリプトで作ったゲームはスマートフォンからでも遊べるよ！[p]
アイフォーン、アンドロイドはもちろん。アイパッドとかのタブレットでも問題ないわ。[p]
#
おぉー。[p]

#あかね
AppStoreやGooglePlayに向けてアプリ化して販売することもできるから[p]
#
おぉぉ、、やっとの貧困生活から脱出できるかも[p]
#あかね
まぁ、おもしろいゲームつくらないと、売れもしないけどな！[p]
#
くっ。。[p]

#あかね
じゃあ、次に場面を移動してみるね[p]
廊下に移動するよ[p]
[bg  time="3000"  method="crossfade" storage="public_bath.png"  ]

#
お、お風呂に移動したね。[p]

#あかね
寒いよぉ〜。はやく教室に戻ろう。[p]

[bg  time="1000" method="slide"  storage="inn.png" ]
#
あれ、今、場面の移動がちょっと違ったね。[p]
#あかね
うん。急いでたからね。[p]
ティラノスクリプトでは、いろいろな演出を加える事ができて[p]
画面を切り替えるだけでも１０種類以上の演出がつかえるよ。[p]
#
ふむ。便利だ[p]

#あかね
次にメッセージの表示方法を変えてみるね[p]
ティラノスクリプトでは、今みたいなアドベンチャーゲームの他に[r]
ビジュアルノベルのような全画面表示のゲームもつくれるよ。[p]

#

;キャラクター非表示
[chara_hide name="akane"]


;メッセージを全画面に切り替え
[position layer="message0" left=20 top=40 width=1200 height=660 page=fore visible=true ]

どうかな? 物語をじっくり読ませたい場合はこの方式が便利ですね[l][r]
ティラノスクリプトは非常に強力で、柔軟な表現が可能です。[l][cm]

[font size=40]文字のサイズを変更したり
[l][r]
[resetfont]
[font color="pink"]色を変更したり
[resetfont][l][r]

[ruby text=る]ル[ruby text=び]ビを[ruby text=ふ]振ることだって[ruby text=かん]簡[ruby text=たん]単にできます[l]
[cm]

;たて書きにする
[position vertical=true layer=message0 page=fore margint="45" marginl="0" marginr="70" marginb="60"]

このように縦書きで記述することもできます。[r][l]
縦書きでも、横書きの時と同じ機能を使うことができます。[r][l]

;横書きに戻す
[position vertical=false]

横書きと縦書きをシーンによって使い分けることもできます[r][l]
じゃあ、アドベンチャー形式に戻しますね[p]

;メッセージボックスを元に戻す
[position layer="message0" left=160 top=500 width=1000 height=200 page=fore visible=true]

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



どうかな？[p]
ゲームに合わせて自分の好きなデザインを作ってくださいね[p]

あと、デフォルトだとセーブやロードは画面右下のボタンからできるけど[p]
ウィンドウをカスタマイズすれば、、、、[p]

;メニューボタン非表示
@hidemenubutton

;ロールボタン追加;;;;;;;;;;;;;;


; ロールボタン配置

;クイックセーブボタン
[button name="role_button" role="quicksave" graphic="button/qsave.png" enterimg="button/qsave2.png" x="40" y="690"]

;クイックロードボタン
[button name="role_button" role="quickload" graphic="button/qload.png" enterimg="button/qload2.png" x="140" y="690"]

;セーブボタン
[button name="role_button" role="save" graphic="button/save.png" enterimg="button/save2.png" x="240" y="690"]

;ロードボタン
[button name="role_button" role="load" graphic="button/load.png" enterimg="button/load2.png" x="340" y="690"]

;オートボタン
[button name="role_button" role="auto" graphic="button/auto.png" enterimg="button/auto2.png" x="440" y="690"]

;スキップボタン
[button name="role_button" role="skip" graphic="button/skip.png" enterimg="button/skip2.png" x="540" y="690"]

;バックログボタン
[button name="role_button" role="backlog" graphic="button/log.png" enterimg="button/log2.png" x="640" y="690"]

;フルスクリーン切替ボタン
[button name="role_button" role="fullscreen" graphic="button/screen.png" enterimg="button/screen2.png" x="740" y="690"]

;コンフィグボタン（※sleepgame を使用して config.ks を呼び出しています）
[button name="role_button" role="sleepgame" graphic="button/sleep.png" enterimg="button/sleep2.png" storage="config.ks" x="840" y="690"]

;メニュー呼び出しボタン（※ロールボタンを使うなら不要）
[button name="role_button" role="menu" graphic="button/menu.png" enterimg="button/menu2.png" x="940" y="690"]

;メッセージウィンドウ非表示ボタン
[button name="role_button" role="window" graphic="button/close.png" enterimg="button/close2.png" x="1040" y="690"]

;タイトルに戻るボタン
[button name="role_button" role="title" graphic="button/title.png" enterimg="button/title2.png" x="1140" y="690"]

;;ロールボタン追加終わり


こんな風にゲームに必要な機能を画面の上に持たせることも簡単にできるよ[p]
これはロールボタンといって、ボタンに特別な機能を持たせる事ができます。[p]
標準で用意されているのは、[l]
セーブ、[l]
ロード、[l][cm]
タイトルへ戻る、
メニュー表示、
メッセージ非表示、
スキップ、
バックログ、
フルスクリーン切り替え、
クイックセーブ、
クイックロード、
オートモード！
[p]

はぁ、はぁ[p]

#
大丈夫？[p]
これだけあれば、ゲームを作るには困らなそうだね[p]

#あかね
さて、もちろん音楽を鳴らすこともできるよ[l][cm]
それじゃあ、再生するよ？[l][cm]

[link target=*playmusic]【１】うん。再生してください[endlink][r]
[link target=*noplay]【２】いや。今は再生しないで！[endlink]
[s]

*playmusic

[cm]
よし、再生するよ。[l]
@playbgm time="3000" storage=music.ogg loop=true
徐々にフェードインしながら再生することもできるんだ[l][cm]

@jump target="*common_bgm"

*noplay
[cm]
うん。わかった。再生はしないね。[l][cm]
また、試してみてね[l][cm]

*common_bgm

あ、そうそう[l][cm]
今みたいな選択肢で物語を分岐することも、簡単にできるよ。[l][cm]

#あかね
ここらで、別のキャラクターに登場してもらいましょうか[l][cm]
やまとー[p]
[chara_show name="yamato"]

こんな風に。簡単です。[l][r]
キャラクターは何人でも登場させることができるから、試してみてね。[p]

#yamato
おい、俺もう、帰っていいかな？[l][cm]

#akane
あ、ごめんごめん。ありがとう[l][cm]

[chara_hide name="yamato"]

#akane
これでティラノスクリプトの基本機能の説明は終わりだけど[p]
どうだったかな？[p]

#
うん、これなら自分でも作れそうな気がしてきたよ[p]

#あかね
よかった！[p]
最初は、ティラノスクリプト公式ページのチュートリアルをやってみると良いと思うよ！[p]
もちろん、このゲームもティラノスクリプトで動いてるから、参考になると思うし。[p]
ぜひ、ゲーム制作にチャレンジしてみてね[p]
プレイしてくれてありがとう。[p]

最後にティラノスクリプトで役立つ情報へのリンクを表示しておくから
確認してみてね。[p]

[cm]

*button_link

@layopt layer=message0 visible=false
@layopt layer=fix visible=false
[anim name="akane" left=600 time=1000]

;リンクボタンを表示
[glink text="ティラノビルダーの紹介" size=20 width=500 x=30 y=100 color=blue target=tyranobuilder ]
[glink text="制作事例" size=20 width=500 x=30 y=160 color=blue target=example ]
[glink text="応用テクニック" size=20 width=500 x=30 y=220 color=blue target=tech ]
[glink text="役に立つ情報源" size=20 width=500 x=30 y=280 color=blue target=info ]
[glink text="タグリファレンス" size=20 width=500 x=30 y=340 color=blue target=tagref ]

[s]

*tyranobuilder

[cm]
@layopt layer=message0 visible=true
@layopt layer=fix visible=true;
[font color-"red"]
「ティラノビルダー」
[resetfont]
という無料の開発ツールもあります。[p]

[image layer=1 page=fore visible=true top=10 left=50 width=560 height=400  storage = builder.png]

これは、グラフィカルな画面でノベルゲームを作れるツールです[p]
スクリプトが苦手な人でもゲーム制作を行うことができるからぜひ試してね。[p]
[freeimage layer=1]

@jump target=button_link

[s]
*example
@layopt layer=message0 visible=true
@layopt layer=fix visible=true
これまで、ティラノスクリプトを使って沢山のゲームが作成されています。[p]
一部の制作事例を公式サイトに乗せているのでよければ確認してくださいね。[p]

[iscript]
window.open("http://tyrano.jp/home/example");
[endscript]

@jump target=button_link

[cm]
[s]

*tech
@layopt layer=message0 visible=true
@layopt layer=fix visible=true
このサンプルでは、ティラノスクリプトのごく一部の機能しか紹介できていません[p]
さらに出来ることを知りたい場合、スクリプトを丸ごとダウンロードできるようになっているので[p]
そのサンプルを触ってみることをオススメします！[p]

[iscript]
window.open("http://tyrano.jp/home/demo");
[endscript]

@jump target=button_link


*info
@layopt layer=message0 visible=true
@layopt layer=fix visible=true
ティラノスクリプトでわからないことがあったら[p]
公式掲示板で質問したり、Wikiなどもありますので参考にしてみてください[p]
@jump target=button_link

*tagref
@layopt layer=message0 visible=true
@layopt layer=fix visible=true
タグは詳細なリファレンスページが用意されています。[p]
このページでさらに詳細な使い方を身につけてください[p]

[iscript]
window.open("http://tyrano.jp/home/tag");
[endscript]

@jump target="*button_link"

[s]