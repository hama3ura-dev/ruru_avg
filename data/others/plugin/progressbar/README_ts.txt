------------------------------------------------
# ティラノスクリプト用 複数表示対応バーゲージプラグイン
------------------------------------------------

シンプルなゲージUI表示プラグインです。
HP / MP / 好感度 / ボスHPなど、ゲーム用のゲージ表示を簡単に実装できます。

## 特徴

- 複数のバーゲージを同時表示
- ゲージの角丸、ゲージ色、背景色、枠線色を指定
- 途中でゲージ色を変更
- 表示位置・サイズをタグ引数で指定

## 導入方法

### 1. プラグインを配置

`data/others/plugin/` フォルダ内に `progressbar` フォルダごと入れる

### 2. `first.ks` などで読み込む

`first.ks` で `[plugin name="progressbar"]` と書く

# 使用可能タグ一覧

| タグ名                 | 内容           |
| ---------------------- | -------------- |
| `start_progressbar`    | バーゲージ生成 |
| `value_progressbar`    | ゲージ値変更   |
| `barcolor_progressbar` | ゲージ色変更   |
| `free_progressbar`     | ゲージ削除     |

# start_progressbar

ゲージを生成します。

## 使用例

```
[start_progressbar name="hp" max=100 value=80 layer=0 x=100 y=100 width=400 height=24 time=300 barcolor="0xff5555" bgcolor="0x333333" bordercolor="0xffffff" borderwidth=2 radius=8]
```

## パラメータ

| パラメータ    | 説明                         |
| ------------- | ---------------------------- |
| `name`        | ゲージ識別名                 |
| `max`         | 最大値                       |
| `value`       | 初期値                       |
| `layer`       | 表示レイヤー                 |
| `x`           | 横位置(px)                   |
| `y`           | 縦位置(px)                   |
| `width`       | 横幅(px)                     |
| `height`      | 高さ(px)                     |
| `time`        | 値変更アニメーション時間(ms) |
| `barcolor`    | ゲージ色                     |
| `bgcolor`     | 背景色                       |
| `bordercolor` | 枠線色                       |
| `borderwidth` | 枠線の太さ(px)               |
| `radius`      | 角丸(px)                     |

# value_progressbar

ゲージの値を変更します。

## 使用例

```
[value_progressbar name="hp" value=30 time=500]
```

## パラメータ

| パラメータ | 説明                                                         |
| ---------- | ------------------------------------------------------------ |
| `name`     | 対象ゲージ名                                                 |
| `value`    | 変更後の値                                                   |
| `time`     | 今回のみのアニメーション時間(ms)。未指定時は生成時設定を使用 |

# barcolor_progressbar

ゲージ色のみ変更します。

HP低下時に赤色へ変更したい場合などに利用します。

## 使用例

```
[barcolor_progressbar name="hp" barcolor="0xff0000"]
```

## パラメータ

| パラメータ | 説明             |
| ---------- | ---------------- |
| `name`     | 対象ゲージ名     |
| `barcolor` | 変更後のゲージ色 |

# free_progressbar

ゲージを削除します。

## 使用例

```
[free_progressbar name="hp" time=300]
```

## パラメータ

| パラメータ | 説明                   |
| ---------- | ---------------------- |
| `name`     | 対象ゲージ名           |
| `time`     | フェードアウト時間(ms) |

# 複数ゲージ表示例

```
[start_progressbar name="hp" max=100 value=80 layer=0 x=100 y=100 width=400 height=24 time=300 barcolor="0xff5555" bgcolor="0x333333"]

[start_progressbar name="mp" max=100 value=50 layer=0 x=100 y=140 width=400 height=24 time=300 barcolor="0x3366ff" bgcolor="0x222244"]

[start_progressbar name="favor" max=100 value=20 layer=0 x=100 y=180 width=400 height=24 time=300 barcolor="0xff66cc" bgcolor="0x442233"]
```

# HP低下時の色変更例

```
[value_progressbar name="hp" value=20 time=500]

[barcolor_progressbar name="hp" barcolor="0xff0000"]
```

# 注意事項

- name には半角英数字もしくはアンダースコア、ハイフンのみ使用してください
- 同じ name のゲージを生成すると、以前のゲージは削除されます

# 利用規約

- 商用利用可
- 年齢制限作品利用可
- 改変可
- 再配布禁止
- クレジット表記任意
  - 「Tokinashi」もしくは「ときなし」
  - urlを記載いただける場合は (https://core-about.com/)

# 作者

ときなし / Coredump
