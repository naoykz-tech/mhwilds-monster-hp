# MH Wilds Monster HP

Monster Hunter Wilds（Steam版PC）向けの Lua MOD です。
大型モンスターの **名前・現在HP・最大HP・残りHP%** を画面に表示することを目標にしています。

> 🚧 **開発中**
> **いまの到達点：大型モンスターの名前（カタカナ）・今のHP・最大HPを、HPの残りに応じた色つきで表示できた（2026-12-11 動作確認）**
> 次の目標：HP を「残り○%」の数字でも表示し、画面の表示を整理する

## 進捗状況

| # | ステップ | 状態 |
| --- | --- | --- |
| 1 | REFramework を導入する | ✅ 完了 |
| 2 | 画面に「Hello World」を表示する | ✅ 完了（2026-11-10 ゲーム内で確認） |
| 3 | 設定画面（ON/OFF・表示位置）を付ける | ⬜ 一度書いたが、いまのコードには入っていない（作り直す予定。以前のコードはGitの履歴に残っている） |
| 4 | 設定値を保存できるようにする | ⬜ 上と同じ（作り直す予定） |
| 5 | プレイヤーの情報（HP・座標など）を1つ取得する | ✅ 完了（2026-11-28 座標を画面に表示） |
| 6 | 大型モンスターを取得する | ✅ 完了（2026-12-06 最大HPが1000より大きいもので大型を見分けた） |
| 7 | モンスターHPを画面表示する | 🔧 カタカナの名前・今のHP / 最大HP・色分け（半分未満で黄色、4分の1未満で赤）・HP0から3分で非表示まで動作確認（2026-12-11）・「残り○%」の数字表示はこれから |
| 8 | ZIP化して別環境で導入確認する | ⬜ 未着手 |
| 9 | Fluffy Mod Manager 対応 | ⬜ 未着手 |

✅ 完了　🔧 作業中・未確認　⬜ 未着手

日付ごとの細かい記録は [docs/progress.md](docs/progress.md) にあります。

## 前提ツール

| ツール | 必須 | 用途 |
| --- | --- | --- |
| Monster Hunter Wilds（Steam版） | ✅ | 実行環境 |
| [REFramework](https://github.com/praydog/REFramework-nightly/releases) | ✅ | Lua MOD を動かす土台 |
| Fluffy Mod Manager | 任意 | MOD の ON/OFF 管理 |

## 導入方法

1. REFramework をゲームフォルダに導入し、ゲーム起動時に REFramework のメニューが出ることを確認します。
2. このリポジトリの `src/monster_hp.lua` を、次の場所にコピーします。

```
steamapps/common/MonsterHunterWilds/
└ reframework/
   └ autorun/
      └ monster_hp.lua   ← ここに置く
```

3. 日本語の名前を出すため、`C:\Windows\Fonts` にある `meiryo.ttc` を、ゲームフォルダの `reframework/fonts/` にコピーします（`fonts` フォルダがなければ作ります）。
4. ゲームを起動し、画面に `Hello World` と、近くの大型モンスターの「名前 HP: 今のHP / 最大HP」が表示されれば成功です。HPが半分を切ると黄色、4分の1を切ると赤になり、HPが0になって3分たつと表示が消えます。

## アンインストール

`reframework/autorun/monster_hp.lua` を削除してください。
設定ファイルを消す場合は `reframework/data/monster_hp_config.json` も削除します。

## フォルダ構成

```
mhwilds-monster-hp/
├ src/
│  └ monster_hp.lua          … MOD本体
├ docs/
│  ├ discovered-types.md     … ゲーム内部の調査メモ
│  ├ progress.md             … 進捗ログ（日付ごとの記録）
│  └ qa.md                   … 学習中の質問と答え
├ README.md
└ .gitignore
```

## 対応バージョン

| 項目 | バージョン |
| --- | --- |
| Monster Hunter Wilds | （動作確認したら記入） |
| REFramework | （動作確認したら記入） |

ゲームのアップデートで動かなくなることがあります。調査したクラス名やメソッド名は `docs/discovered-types.md` にバージョンとセットで記録しています。

## 注意

- オンラインで他のプレイヤーに影響する改変や、公平性を損なう用途には使用しないでください。
- 導入前にセーブデータのバックアップをおすすめします。
- 本MODは非公式のファンメイドです。株式会社カプコンとは関係ありません。
