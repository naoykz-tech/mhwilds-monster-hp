# MH Wilds Monster HP

Monster Hunter Wilds（Steam版PC）向けの Lua MOD です。
大型モンスターの **名前・現在HP・最大HP** を、HPの残りに応じた色で画面に表示します。

> ✅ **開発終了（2026年12月）**
>
> **到達点：大型モンスターの名前（カタカナ）・今のHP・最大HPを、HPの残りに応じた色つきで表示できた（2026-12-11 動作確認）**
>
> 今後の機能追加や、ゲームのアップデートへの対応は行いません。

## 進捗状況

| # | ステップ | 状態 |
| --- | --- | --- |
| 1 | REFramework を導入する | ✅ 完了 |
| 2 | 画面に「Hello World」を表示する | ✅ 完了（2026-11-10 ゲーム内で確認） |
| 3 | 設定画面（ON/OFF・表示位置）を付ける | ➖ 今回は対象外（以前のコードはGitの履歴に残っている） |
| 4 | 設定値を保存できるようにする | ➖ 今回は対象外（上と同じ） |
| 5 | プレイヤーの情報（HP・座標など）を1つ取得する | ✅ 完了（2026-11-28 座標を画面に表示） |
| 6 | 大型モンスターを取得する | ✅ 完了（2026-12-06 最大HPが1000より大きいもので大型を見分けた） |
| 7 | モンスターHPを画面表示する | ✅ 完了（カタカナの名前・今のHP / 最大HP・色分け（半分未満で黄色、4分の1未満で赤）は 2026-12-11、HP0から3分で非表示は 2026-12-17 に動作確認） |
| 8 | ZIP化して別環境で導入確認する | ➖ 今回は対象外 |
| 9 | Fluffy Mod Manager 対応 | ➖ 今回は対象外 |

✅ 完了　➖ 今回は対象外

日付ごとの細かい記録は [docs/progress.md](docs/progress.md) にあります。

### 終了時点で残っていること

- 調査用の表示（`Hello World`、`Player OK`、座標、`Enemy` などの数）は、画面に出るまま残しています。
- 「シュ・ウー」と「ガーディアン」系の名前は、ゲーム内の表記と合っているか確認していません。
- 対応表にないモンスターは、名前の代わりに番号（`EM0155_00_0` など）で表示されます。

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

`reframework/autorun/monster_hp.lua` を削除してください。日本語フォントも不要なら、`reframework/fonts/meiryo.ttc` を削除します。

## フォルダ構成

```
mhwilds-monster-hp/
├ src/
│  └ monster_hp.lua          … MOD本体
├ docs/
│  ├ discovered-types.md     … ゲーム内部の調査メモ
│  ├ progress.md             … 進捗ログ（日付ごとの記録・終了）
│  └ qa.md                   … 学習中の質問と答え
├ README.md
└ .gitignore
```

## 対応バージョン

| 項目 | バージョン |
| --- | --- |
| Monster Hunter Wilds | 記録なし（2026年11月〜12月に動作確認） |
| REFramework | 記録なし（同上） |

開発を終了しているため、ゲームのアップデートで動かなくなっても修正しません。調査したクラス名やメソッド名は `docs/discovered-types.md` に記録しています。

## 注意

- オンラインで他のプレイヤーに影響する改変や、公平性を損なう用途には使用しないでください。
- 導入前にセーブデータのバックアップをおすすめします。
- 本MODは非公式のファンメイドです。株式会社カプコンとは関係ありません。
