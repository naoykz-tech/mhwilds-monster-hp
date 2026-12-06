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
