;シーン９ 油壺亭に帰還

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

#
ルルの股間が背中にあたりながら、[l][r]
ポニーの疾走で町までかえってきました。[p]

#melsina
やあルル[p]

#
酒場の前でメルシナさんが迎えてくれる[p]

#melsina
初めての依頼はどうだった？[l][r]
キノコはいっぱいとれた？[p]


#ruru
ん・・・[p]
ちょっとアクシデント。[l][r]
でもキノコは採れた[p]

#
メルシナに手渡す[p]
通常４つ[l][r]
レアキノコ４つだな[l][r]


#melsina
そっか、じゃあ集計をして[l][r]
報酬をたんぱりあげないとね[p]


#melsina
うわ！　ポニーまで手に入れたの？　やるねぇ[p]

今日は見習い冒険者の初勝利だ[l][r]
宿屋１泊と夕食は私がおごるよ！[p]



では６GPを増やしてください

今回の冒険でレベルが１個あがります


#ruru
ん・・・ありがとう。[l][r]
今から野営地に戻るの、ちょっと厳しかった[p]


ちょっとだけ寝込み襲われる心配はありそうだが…

#
お風呂であった、細ロリ好きのショタゴブリンもルルの帰りを出迎えてくれた[p]

#goblin
おかえり、ボクもう待ちわびてたよ[p]

#
そんなこんなで、油壷亭のお風呂で冒険で汚れた体を洗い流すルルなのでした。[p]

#ruru
「はふぅ～」
主に性的に頑張って疲れた身体を風呂で癒す


セッション終了です


