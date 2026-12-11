# ゲーム内部の調査メモ

REFramework の Object Explorer などで見つけたクラス・メソッドを記録します。
**ゲームのアップデートで名前や構造が変わる**ことがあるので、必ずバージョンとセットで書きます。

## 調査環境

| 項目 | バージョン |
| --- | --- |
| Monster Hunter Wilds | |
| REFramework | |
| 調査日 | 2026-11-21 〜 2026-12-06 |

## 記録テンプレート

### （欲しい情報：例）モンスターの現在HP

- 取得元オブジェクト / シングルトン：
- クラス名：
- フィールド / メソッド名：
- 取得できた値の例：
- 確認方法：（例）攻撃して値が減ることを確認
- 備考：

---

## 調査済み一覧

| 欲しい情報 | クラス名 | フィールド / メソッド | 確認済み | 確認したバージョン |
| --- | --- | --- | --- | --- |
| 自分のプレイヤー | app.PlayerManager | getMasterPlayer() | OK | |
| プレイヤー一覧 | app.PlayerManager | PlayerList（フィールド） | まだ（Object Explorer で見ただけ） | |
| 1人分の入れ物 | app.cPlayerManageControl | PlayerInfo（フィールド） | まだ（Object Explorer で見ただけ） | |
| ハンターの体 | app.cPlayerManageInfo | `<Object>k__BackingField`（via.GameObject） | OK | |
| 位置の部品 | via.GameObject | get_Transform() | OK | |
| 座標 | via.Transform | get_Position() | OK | |
| 敵の管理係 | app.EnemyManager（シングルトン） | — | OK | |
| 敵のリスト | app.EnemyManager | `_EnemyList`（フィールド） | OK | |
| 敵の配列（枠700） | app.cManageArray1<app.cEnemyManageInfo> | `_RawArray`（フィールド） | OK | |
| 敵の入れ物 | app.cEnemyManageInfo | `<Context>k__BackingField`（app.cEnemyContextHolder） | OK | |
| 敵のキャラ情報 | app.cEnemyContextHolder | `_Chara`（app.cCharacterContext） | OK | |
| 体力の管理係 | app.cCharacterContext | get_HealthManager()（app.cHealthManager） | OK | |
| 最大HP | app.cHealthManager | get_MaxHealth() | OK（大型は数千〜数万、小型は1前後） | |
| 今のHP | app.cHealthManager | get_Health() | OK（攻撃すると減る） | |
| モンスターの体 | app.cEnemyManageInfo | `<Character>k__BackingField`（app.EnemyBossCharacter） | OK | |
| 体のGameObject | app.EnemyBossCharacter | get_GameObject() | OK | |
| ゲーム内の名前 | via.GameObject | get_Name()（例：EM0155_00_0_30200129_190） | OK（前半の EM番号_00_0 が種類。EM0155＝ププロポル） | |

---

## モンスターの種類番号と名前の対応表

- get_Name() で取れる名前の前半（`EM0155_00_0` の部分）が、モンスターの種類を表す。
- 番号と名前の対応は、dtlnor さんの MonsterHunterWildsModding wiki の「Monster IDs」にある（https://github.com/dtlnor/MonsterHunterWildsModding/wiki/Monster-IDs ）。
- 取得できた写しは 2026-10-22 時点のもの。そのあとに追加されたモンスターは載っていないかもしれない。
- src/monster_hp.lua の `monster_names` に、大型モンスターだけを写してカタカナにしてある。表にない種類は番号のまま表示される。
- 練習用の的（EM0165 Barrel Puncher）は訓練場のもので、モンスターではないので表から外した。
- Object Explorer の `0xBE` などの番号は16進数。10進数の 190 と同じ。

## 画面に日本語を出す方法

- `draw.text` は、そのままだと日本語が四角になる。
- `C:\Windows\Fonts` の meiryo.ttc を、ゲームフォルダの `reframework/fonts/` にコピーする。
- `imgui.load_font("meiryo.ttc", 20, {0x20, 0xFF, 0x3000, 0x30FF, 0})` で読み込み（英数字とカタカナなどの範囲だけ）、表示の前後を `imgui.push_font(font)` と `imgui.pop_font()` ではさむ。
- この範囲には漢字が入っていないので、漢字を出したいときは範囲を広げる必要がある。
