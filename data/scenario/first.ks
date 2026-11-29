;一番最初に呼び出されるファイル

[title name="小猛獣ルルの冒険"]

[stop_keyconfig]

;ダイスプラグイン
[plugin name=dice]

;複数表示対応 プログレッシブバー プラグイン
[plugin name="progressbar"]

;Switch Caseが使えるプラグイン
[plugin name=switch]


;ティラノスクリプトが標準で用意している便利なライブラリ群
;コンフィグ、CG、回想モードを使う場合は必須
@call storage="tyrano.ks"

;ゲームで必ず必要な初期化処理はこのファイルに記述するのがオススメ

;メッセージボックスは非表示
@layopt layer="message" visible=false

;最初は右下のメニューボタンを非表示にする
[hidemenubutton]

;タイトル画面へ移動
@jump storage="title.ks"

[s]


