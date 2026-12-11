# Law Hierarchy

Unity のヒエラルキーを見やすくするエディタ拡張「Law Hierarchy」の更新情報を置く場所です。
ツール本体のコードはここにはありません。ツールは BOOTH で販売中です。

- 紹介ページ：https://lawdamassy.github.io/law-hierarchy/
- 販売ページ（BOOTH）：https://lawdamassy.booth.pm/items/9344958
- `version.json`：最新のバージョン。ツールが 1 日 1 回これを見て、新しいバージョンがあれば設定画面で知らせます
- 更新するときは、BOOTH の購入履歴から新しいバージョンをダウンロードして、今のプロジェクトにそのままインポートしてください（古いファイルは上書きされます）

## Tips

- [カスタムシェーダーの作り方（AI に頼むときの指示書つき）](tips/custom-shader.md)

## 更新履歴

### ver 1.0.2
- フォルダをガラス風の見た目にできるように。スタイルを付けていないフォルダにも、まとめて色・アイコンを付けられるように
- 設定画面のライト／ダークに、Unity 本体の色も合わせるように
- ライト表示で、文字やアイコンが見づらいところを修正
- パッケージの自動仕分けで、中のスクリプトが場所を使っているフォルダは動かさないように（インポート後にエラーが出ることがあったため）
- Project のアイコンを大きくしたときに、フォルダの絵が切れるのを修正
- パッケージの自動仕分けで「同じ名前のフォルダにまとめる」をやめました（衣装のフォルダにアバター名が付いていると、アバターのフォルダに入ってしまうため）。仕分けはルールと「その他」だけで決めます
- パッケージの一番上のフォルダ名が仕分け先と同じ（Hair・Avatars など）とき、中身が仕分け先のフォルダに直接混ざるのを修正。今は「Hair/Hair」のように、フォルダごと入ります

### ver 1.0.1
- 最初の公開版

---

This repository holds update information for "Law Hierarchy", a Unity editor extension for the Hierarchy window.
The tool's code is not here. The tool is sold on BOOTH.

- Web page: https://lawdamassy.github.io/law-hierarchy/
- Store page (BOOTH): https://lawdamassy.booth.pm/items/9344958
- `version.json`: the latest version. The tool checks it once a day and shows a notice in its settings window when a new version is out.
- To update, download the new version from your BOOTH purchase history and import it over the old one.

## Tips

- [Making a custom shader (with a ready-made prompt for AI)](tips/custom-shader.en.md)

## Changelog

### ver 1.0.2
- Folders can now have a glass look. Folders without their own style can get a color and icon all at once
- The light/dark setting of the settings window now also applies to Unity's own colors
- Fixed text and icons that were hard to read in light mode
- Package auto-sorting no longer moves a folder whose scripts use its location (this could cause errors after import)
- Fixed folder icons being cut off when Project icons are enlarged
- Removed "merge into same-name folders" from package auto-sorting (an outfit folder named after an avatar was put into that avatar's folder). Sorting now uses only rules and "Others"
- Fixed packages whose top folder has the same name as the sort destination (Hair, Avatars, etc.) spilling their contents straight into that folder. They now go in as a whole folder, like "Hair/Hair"

### ver 1.0.1
- First public release

© 2026 Lawdamassyしょっぷ
