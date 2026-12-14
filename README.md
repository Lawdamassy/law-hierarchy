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

### ver 1.0.3

#### 追加
- 「ツールを追加」ページ：ツールを分類から探して、追加・外す・左の欄へのピン留め（最大 8 個）ができるようになりました。新しいツールには印が付きます
- 併用モード：ほかの Hierarchy 拡張と一緒に使うとき、重なりやすい表示（タグ・レイヤー、コンポーネントのアイコン、オン・オフ、親子の線、フォルダの線）をまとめて止められます。右端の余白（0〜160px）も設定できます
- 重なると分かっている拡張（lilEditorToolbox など）を見つけたとき、一度だけ案内を出します
- Law のロックがほかの拡張に外されたとき、一度だけ知らせます

#### 変更
- 「アバターの重さ」をツールにしました。1.0.2 以前から使っている場合は自動で追加されます（外したあとは戻りません）
- アバターの重さのアイコンをメーターの形にしました

#### 修正
- 「Unity に適用」の設定が、Unity を再起動するたびに消えていた問題を修正しました
- 一部の設定ファイルが、再起動後に読めなくなることがある問題を修正しました
- 画像ツールをオフにしても、「画面の設定」や Unity の色のページに画像の行や空白が残っていた問題を修正しました
- 編集モードで、選んだツールの後ろに前の光が残っていた問題を修正しました
- アバターの重さの窓が、大きさを変えたときに一瞬伸びて見えた問題を修正しました

#### 注意
- 「Unity に適用」の修正により、1.0.2 で消えていた設定が効くようになります。更新後に Unity の見た目が変わって見える場合は、設定の「Unity」ページで確認してください

#### 既知の問題
- 保存していないシーンで再生して止めると、色とロックの記録が消え、「編集できない」状態だけが残ることがあります。Law でロックを押すと外れます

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

### ver 1.0.3

#### Added
- "Add tools" page: browse tools by category, add or remove them, and pin up to 8 to the left column. New tools are marked
- Coexist mode: when using another Hierarchy extension, turn off the displays that tend to overlap (tag/layer, component icons, on/off toggle, tree lines, folder lines) all at once. The right-edge margin (0–160px) can also be set
- A one-time notice when an extension known to overlap (lilEditorToolbox, etc.) is found
- A one-time notice when another extension removes a Law lock

#### Changed
- "Avatar weight" is now a tool. If you used 1.0.2 or earlier, it is added automatically (it will not come back once removed)
- The avatar weight icon is now a meter

#### Fixed
- The "Apply to Unity" setting was lost every time Unity restarted
- Some settings files could fail to load after a restart
- With the image tool off, image rows and blank space remained on the Display settings and Unity color pages
- In edit mode, the previous highlight stayed behind the selected tool
- The avatar weight window briefly stretched when resized

#### Note
- Because of the "Apply to Unity" fix, settings that were lost in 1.0.2 now take effect. If Unity looks different after updating, check the "Unity" page in the settings

#### Known issue
- In an unsaved scene, entering and leaving Play mode can drop the color and lock records, leaving only the "not editable" state. Pressing Law's lock removes it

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
