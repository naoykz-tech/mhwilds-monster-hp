# 進捗ログ

このMODの開発で「何ができたか」「次に何をするか」を日付順に記録します。
新しい記録は **上に追加** していきます。

<!-- 新しい日の記録はこの下に、同じ形（できたこと／わかったこと／まだ確認していないこと／次にやること）で追加する -->

---

## 2026-12-11　モンスターの名前（カタカナ）・色分け・自動で消える表示ができた 🎉

**できたこと**
- モンスターの体（GameObject）の名前から種類番号（例：EM0155_00_0）を切り出し、表で引いて名前を表示できた
- 日本語フォント（meiryo.ttc）を読み込み、カタカナの名前を画面に出せた（imgui.load_font と push_font / pop_font）
- HPの残り割合で色を変えた（半分を切ると黄色、4分の1を切ると赤、それ以外は青）
- HPが0になって3分たつと、そのモンスターの表示を消すようにした
- 数字の小数点以下を消した（string.format の %.0f）
- 表示位置を全部まとめて下に100ずらした
- 大型モンスターの種類番号と名前の対応表を、wiki から取って表にした

**わかったこと**
- 名前の道のり：app.cEnemyManageInfo → `<Character>k__BackingField` → get_GameObject() → get_Name()。名前は「EM0155_00_0_30200129_190」の形で、前半の EM0155_00_0 が種類（EM0155 はププロポル）
- Object Explorer の番号は16進数。No.190 は 0xBE
- 種類番号と名前の対応表は dtlnor さんの MonsterHunterWildsModding wiki（Monster IDs）にある。取得できた写しは2026-10-22時点のもので、そのあとに追加されたモンスターは載っていないかもしれない
- 表に名前がないモンスターは、番号のまま表示される（`monster_names[key] or key or name` の保険）
- 色の指定は B・G・R の順。赤は 0xFF0000FF、黄色は 0xFF00FFFF
- 表だけカタカナにしても四角になる。フォントの読み込みとセットで必要
- 「ガーディアン」系の正式な日本語名には漢字が入るが、フォントの範囲をカタカナまでにしているのでカタカナで書いた
- 練習用の的（EM0165 Barrel Puncher）は訓練場のもので、モンスターではないので表から外した
- 確認用に表示を一時的に変えて、どこまで合っているかを切り分けると原因がわかりやすい（`key` と元の名前を並べて出した）

**まだ確認していないこと**
- 「3分で消える」を実際に3分待って確かめていない（`HIDE_SECONDS` を短くして試すのがおすすめ）
- カタカナ名のうち、シュ・ウーと、ガーディアン系の名前は記憶で書いたもので、ゲーム内の表示と合っているか未確認
- 設定画面と保存（ステップ3・4）は、いまのコードには入っていない

**次にやること**
1. HP を「残り○%」の数字でも表示する
2. 調査用の表示（Hello World、Player OK、座標、Enemy の数など）を整理する
3. 設定画面と保存を作り直す
4. 表にない新しいモンスターの名前を足していく

---

## 2026-12-06　大型モンスターのHPを取得できた 🎉

**できたこと**
- app.cEnemyManageInfo → `<Context>k__BackingField` → `_Chara` → get_HealthManager とたどり、モンスターの今のHP（get_Health）と最大HP（get_MaxHealth）を取得できた
- 最大HPが1000より大きいものだけを表示して、大型モンスター（このときは7体）を見分けられた
- ププロポルを攻撃して、No.190 の HP が減ることを確認できた

**わかったこと**
- `_Chara` はカード（app.cEnemyManageInfo）のすぐ中ではなく、`<Context>k__BackingField`（app.cEnemyContextHolder）の中にある
- どこで止まっているかわからないときは、途中まで取れた数（Chara / HM）を数えて画面に出すと、原因の場所がわかる
- 途中で空っぽ（nil）になるかもしれない箱は、`if ○○ ~= nil then` で確かめてから先に進む
- 小型モンスターも MaxHP が 1 より大きいことがある。1000 を境にすると大型だけが残った
- 色の指定（0xFF00FFFF など）は REFramework では順番が違い、水色のつもりが黄色で表示された
- Object Explorer で手で探すと、モンスターが出たり消えたりして見失いやすい。道のりがわかったら Lua で調べるほうが確実

**次にやること**
1. HP を「残り○%」で表示する
2. 番号ではなく、モンスターの名前を表示する
3. 調査用の表示（Hello World、Player OK、座標、Enemy の数など）を整理する

---

## 2026-11-28　座標の表示と、モンスターの数え上げができた 🎉

**できたこと**
- Object Explorer の TDB Fields をたどり、PlayerManager → PlayerList → cPlayerManageControl → PlayerInfo → GameObject → Transform → Position という道のりを自分で見つけた
- Lua で getMasterPlayer() → `<Object>k__BackingField` → get_Transform → get_Position とたどり、自分のプレイヤーの座標（X・Y・Z）を画面に表示できた
- string.format で小数点以下を1桁にそろえて、座標を見やすくした
- app.EnemyManager の `_EnemyList` → `_RawArray` を取り出し、for 文で700個の枠を数えて「Enemy: 186」のようにモンスターの数を表示できた

**わかったこと**
- メソッドの行を開いても説明書き（Virtual Index や Flags）しか出ない。本物の中身はフィールド（TDB Fields）からたどる
- `<Object>k__BackingField` のような名前は C# が自動で付けた名前で、`<` `>` も名前の一部。0x10 などは場所の番号なので名前には入れない
- RE Engine では Y が高さ。立っているだけでも小数点以下は細かく動く
- Object Explorer では、座標のような「値型」の数字は表示されない
- モンスターのリストは700個の枠があり、中身が入っているのはとびとびの番号。どの番号に入っているかは ValidIndexManager が管理している
- 数えた数（186前後）は、小型モンスターも含んだ数

**次にやること**
1. 数えたモンスターの中から、大型モンスターだけを見分ける
2. Enemy まわりで見つけた名前を docs/discovered-types.md に記録する
3. 設定画面と設定保存の動作確認

---

## 2026-11-21　自分のプレイヤーを取得できた 🎉

**できたこと**
- REFramework の Object Explorer で app.PlayerManager を開き、TDB Methods から getMasterPlayer() を自分で見つけた
- Lua で app.PlayerManager を呼び出し、getMasterPlayer() で自分のプレイヤーを取得できた
- 画面に緑の文字で「Player OK」を表示できた

**わかったこと**
- 毎フレーム動かしたいコードは、re.on_frame(function() と end) の間に書く必要がある
- end) の外に書くと、スクリプト読み込み時に1回しか動かない（Reset Scripts の瞬間だけ表示される）
- 取れなかったときに別の文字（PM NG / Player NG）を出すと、どこで止まっているか調べやすい
- draw.text は日本語を表示できない（四角になる）ので、表示する文字は英語にする

**次にやること**
1. プレイヤーの座標を取得して画面に出す
2. 見つけたクラス名・メソッド名を docs/discovered-types.md に記録する
3. 設定画面と設定保存の動作確認

---

## 2026-11-10　Hello World 表示に成功 🎉

**できたこと**
- GitHub にリポジトリを作成し、README・MOD本体・調査メモのひな形を用意した
- `src/monster_hp.lua` を `reframework/autorun/` に置いてゲームを起動し、画面に「Hello World」が表示されることを確認した
- リポジトリを公開（Public）にして、友達にも見てもらえるようにした

**わかったこと**
- REFramework 経由で Lua スクリプトが正しく読み込まれ、`re.on_frame` と `draw.text` で画面に文字を出せる

**まだ確認していないこと**
- REFramework メニュー内の設定画面（ON/OFF・表示位置）が表示・操作できるか
- 設定を変えたあと、ゲームを再起動しても設定が残っているか

**次にやること**
1. 設定画面と設定保存の動作確認
2. プレイヤーの情報（HP・座標など）を1つ取得して画面に出す
3. 見つけたクラス名・メソッド名を `docs/discovered-types.md` に記録する

**動作環境**
- Monster Hunter Wilds：（バージョンを記入）
- REFramework：（バージョンを記入）

