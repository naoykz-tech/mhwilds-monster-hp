# ゲーム内部の調査メモ

REFramework の Object Explorer などで見つけたクラス・メソッドを記録します。
**ゲームのアップデートで名前や構造が変わる**ことがあるので、必ずバージョンとセットで書きます。

## 調査環境

| 項目 | バージョン |
| --- | --- |
| Monster Hunter Wilds | |
| REFramework | |
| 11/21 | |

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

| 自分のス名   | app.PlayerManager | フィールド / getMasterPlayer() | まだ | 確認したバージョン |
| --- | --- | --- | --- | --- |
| 自分のプレイヤー | app.PlayerManager | getMasterPlayer() | OK | |

| プレイヤー一覧 | app.PlayerManager | PlayerList（フィールド） | まだ | |
| 1人分の入れ物 | app.cPlayerManageControl | PlayerInfo（フィールド） | まだ | |
| ハンターの体 | app.cPlayerManageInfo | GameObject（フィールド） | まだ | |
| 位置の部品 | via.GameObject | Transform | まだ | |
| 座標 | via.Transform | Position（プロパティ） | まだ | |