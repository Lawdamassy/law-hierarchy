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

### ver 1.0.4

#### 追加
- 新しいツール「フォルダ整理」：散らかったフォルダとファイルを、中身を見てタグごとのフォルダへ仕分けます。動かす前に行き先を確かめられ、新しいものから順に元に戻せます。参照は外れません
- 新しいツール「オートセーブ」：決めた間隔で、変更のあったシーンのバックアップを Assets の外に取ります。シーンの自動上書き保存も選べます（最初はオフ）
- 新しいツール「パッケージの検査」：.unitypackage をインポートする前に中のコードを読み、ファイルをまとめて消せる形があれば知らせます。コードは動かしません
- 新しいツール「Unity の軽量化」：「Hold on」を長くする待機プロセスを止め、同じ中身のファイルや参照のないファイルを見つけます
- 新しいツール「Missing Finder」：スクリプトが抜けたコンポーネントを探して、どのツールのものかを調べます。まとめて取り除くこともできます
- 新しいツール「Pink Finder」：ピンクになったマテリアルを探して、どのシェーダーが足りないかを調べます
- 新しいツール「Quick Place」：Project のプレハブにカーソルを合わせてキーを押すと、Hierarchy に置きます
- 新しいツール「Animation Customizer」：Animation ウィンドウの行とキーを色分けします。キーをドラッグしている途中で Shift を押すと、ほかの行のキーの位置に吸い付きます
- 新しいツール「Keyframe Beats」：Animation ウィンドウの下にオーディオ波形（波形・スペクトログラム）を出し、再生に合わせて音を鳴らします。オーディオクリップの Load Type は Decompress On Load にしてください
- 新しいツール「Animation Path Fixer」：オブジェクトの名前や親子を変えたとき、アニメーションのパスを自動で直します。Ctrl+Z で名前を戻すと、パスも戻ります。直す前のアニメーションは、プロジェクトのフォルダの `AnimationPathFixerBackup` に残します
- フォルダ：ブックマークと「戻る・進む」、ファイルのマーカー、フォルダのショートカットキー、Project のゼブラ・行の区切り線・ルートの区切り線
- パッケージ：「! MyAssets」に新しいフォルダを作ると、仕分けルールに自動で追加されます。足りないフォルダをまとめて作るボタンと、「シーン」の棚があります
- 「ツールを追加」：お気に入り（星）、並び方の切り替え、開いたツールのページから戻るボタン
- 左の欄：ツールをいくつでも出せます（これまでは 8 個まで）
- コンポーネントのアイコン：種類の一覧に、プロジェクトで見つかった種類が自動で足されます
- お知らせ：画面の下に小さく出ます
- ツール画面の帯：設定画面と同じように動きます（軽量モードでは止まります）
- 「使い方」ページ：「困ったとき」の手順を見られます
- Unity 6（6000.0）：動作を確認しています
- 新しいツールの足し方：「ツールを追加」から足せます。「フォルダ整理」と「オートセーブ」は、ツールの並びを変えていなければ最初から入ります

#### 修正
- 2 つ目以降のプロジェクトで「! MyAssets」が作られなかった問題を修正しました
- インポートの仕分けが、Materials・Textures などどの商品にもあるフォルダ名に引っ張られていた問題を修正しました
- 設定画面の切り替えの部分が、スクロールと一緒に動いていた問題を修正しました
- Ctrl+Z を重ねると、追加したツールが外れてしまうことがあった問題を修正しました
- テーマを切り替えると、色や見た目のほかに一般の並びまで変わっていた問題を修正しました

### ver 1.0.3

#### 追加
- 「ツールを追加」ページ：ツールを分類から探して、追加・外す・左の欄へのピン留め（最大 8 個）ができます。新しいツールには印が付きます
- 併用モード：ほかの Hierarchy 拡張と一緒に使うとき、重なりやすい表示（タグ・レイヤー、コンポーネントのアイコン、オン・オフ、親子の線、フォルダの線）をまとめて止められます。右端の余白（0〜160px）も設定できます
- 重なる拡張の案内：重なると分かっている拡張（lilEditorToolbox など）を見つけたとき、一度だけ案内を出します
- ロックのお知らせ：Law のロックがほかの拡張に外されたとき、一度だけ知らせます
- アバターの重さ：ツールとして追加・外すができます。1.0.2 以前から使っている場合は自動で追加されます（外したあとは戻りません）。アイコンはメーターの形です

#### 修正
- 「Unity に適用」の設定が、Unity を再起動するたびに消えていた問題を修正しました（更新後に Unity の見た目が変わって見えるときは、設定の「Unity」ページで確認してください）
- 一部の設定ファイルが、再起動後に読めなくなることがある問題を修正しました
- 画像ツールをオフにしても、「画面の設定」や Unity の色のページに画像の行や空白が残っていた問題を修正しました
- 編集モードで、選んだツールの後ろに前の光が残っていた問題を修正しました
- アバターの重さの窓が、大きさを変えたときに一瞬伸びて見えた問題を修正しました

### ver 1.0.2

#### 追加
- フォルダのガラス表示：フォルダをガラス風の見た目にできます。スタイルを付けていないフォルダにも、まとめて色・アイコンを付けられます
- ライト／ダーク：設定画面の切り替えに、Unity 本体の色も合わせます

#### 修正
- ライト表示で、文字やアイコンが見づらかった問題を修正しました
- Project のアイコンを大きくしたときに、フォルダの絵が切れる問題を修正しました
- パッケージの自動仕分けで、中のスクリプトが場所を使っているフォルダまで動かしてしまい、インポート後にエラーが出ることがあった問題を修正しました
- パッケージの自動仕分けで、衣装のフォルダにアバター名が付いていると、アバターのフォルダに入ってしまう問題を修正しました（仕分けはルールと「その他」だけで決めます）
- パッケージの一番上のフォルダ名が仕分け先と同じ（Hair・Avatars など）とき、中身が仕分け先のフォルダに直接混ざる問題を修正しました（「Hair/Hair」のように、フォルダごと入ります）

### ver 1.0.1

#### 追加
- 最初の公開版です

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

### ver 1.0.4

#### Added
- New tool "Folder Organizer": sorts cluttered folders and files into tag folders by looking at their contents. You can check where things will go before moving, and undo runs from the newest. References are kept
- New tool "Auto Save": backs up changed scenes outside Assets at a set interval. Automatic overwrite-saving is also available (off by default)
- New tool "Package Check": reads the code inside a .unitypackage before import and warns about code that could delete files in bulk. No code is run
- New tool "Lighten Unity": stops the standby processes that lengthen "Hold on", and finds files with identical contents and files nothing refers to
- New tool "Missing Finder": finds components whose script is missing and works out which tool they belong to. They can be removed in bulk
- New tool "Pink Finder": finds pink materials and works out which shader is missing
- New tool "Quick Place": hover a prefab in the Project window and press a key to place it in the Hierarchy
- New tool "Animation Customizer": colors the rows and keys of the Animation window. Hold Shift while dragging a key to snap it to keys on other rows
- New tool "Keyframe Beats": shows the audio waveform (waveform or spectrogram) under the Animation window and plays the sound along with playback. Set the audio clip's Load Type to Decompress On Load
- New tool "Animation Path Fixer": fixes animation paths automatically when you rename or re-parent an object. Undo the rename with Ctrl+Z and the paths go back too. A copy from before each fix is kept in `AnimationPathFixerBackup` in the project folder
- Folders: bookmarks with back/forward, file markers, folder shortcut keys, and zebra stripes, row lines and root lines in the Project window
- Packages: a new folder made under "! MyAssets" is added to the sorting rules automatically. There is a button that creates all missing folders, and a "Scenes" shelf
- "Add tools": favorites (star), list layouts, and a back button on a tool page opened from there
- Left column: holds any number of tools (it was limited to 8)
- Component icons: types found in the project are added to the list automatically
- Notices: appear as a small message at the bottom of the window
- Tool window header: animates like the settings window (it stops in lightweight mode)
- Help page: has a "Troubleshooting" card
- Unity 6 (6000.0): tested
- Adding the new tools: add them from "Add tools". "Folder Organizer" and "Auto Save" are there from the start unless you have rearranged your tools

#### Fixed
- "! MyAssets" was not created in a second project
- Import sorting was pulled toward folder names every product has, such as Materials and Textures
- The page switcher in the settings window moved with the scroll
- Repeated Ctrl+Z could remove a tool you had just added
- Switching themes also changed the General layout, not only colors and looks

### ver 1.0.3

#### Added
- "Add tools" page: browse tools by category, add or remove them, and pin up to 8 to the left column. New tools are marked
- Coexist mode: when using another Hierarchy extension, turn off the displays that tend to overlap (tag/layer, component icons, on/off toggle, tree lines, folder lines) all at once. The right-edge margin (0–160px) can also be set
- Overlap notice: shows a one-time notice when an extension known to overlap (lilEditorToolbox, etc.) is found
- Lock notice: shows a one-time notice when another extension removes a Law lock
- Avatar weight: a tool you can add or remove. If you used 1.0.2 or earlier, it is added automatically (it will not come back once removed). Its icon is a meter

#### Fixed
- The "Apply to Unity" setting was lost every time Unity restarted (if Unity looks different after updating, check the "Unity" page in the settings)
- Some settings files could fail to load after a restart
- With the image tool off, image rows and blank space remained on the Display settings and Unity color pages
- In edit mode, the previous highlight stayed behind the selected tool
- The avatar weight window briefly stretched when resized

### ver 1.0.2

#### Added
- Glass folders: folders can have a glass look. Folders without their own style can get a color and icon all at once
- Light/Dark: the setting of the settings window also applies to Unity's own colors

#### Fixed
- Text and icons were hard to read in light mode
- Folder icons were cut off when Project icons were enlarged
- Package auto-sorting moved folders whose scripts use their location, which could cause errors after import
- Package auto-sorting put an outfit folder named after an avatar into that avatar's folder (sorting now uses only rules and "Others")
- Packages whose top folder has the same name as the sort destination (Hair, Avatars, etc.) spilled their contents straight into that folder (they now go in as a whole folder, like "Hair/Hair")

### ver 1.0.1

#### Added
- First public release

© 2026 Lawdamassyしょっぷ
