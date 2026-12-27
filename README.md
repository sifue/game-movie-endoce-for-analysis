# Game Movie Encode for Analysis

ゲームの録画をChatGPT Work の GPT-6.3 Astraで振り返るためのWindows用バッチです。FFmpegで720p・15fpsのMP4に変換し、約10分ごとに分割します。処理はPC内で完結します。動画の自動送信はありません。

**[ZIPをダウンロード](https://github.com/sifue/game-movie-endoce-for-analysis/raw/refs/heads/main/Gameplay_Encode.zip)** · [BATの中身](Gameplay_Encode.bat) · [不具合を報告](https://github.com/sifue/game-movie-endoce-for-analysis/issues/new?template=bug.yml)

[図解付きの使い方](https://sifue.github.io/game-movie-endoce-for-analysis/) · [分析プロンプトをコピー](https://sifue.github.io/game-movie-endoce-for-analysis/#coach)

## Windows 11 での準備

1. [FFmpeg公式](https://ffmpeg.org/download.html#build-windows)から案内されている[Gyanの配布ページ](https://www.gyan.dev/ffmpeg/builds/)で [ffmpeg-release-essentials.zip](https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip) を取得し、「すべて展開」します。
2. 例えば `C:\ffmpeg\bin\ffmpeg.exe` となるように配置します。
3. スタートで「環境変数」を検索し、ユーザー環境変数の Path → 編集 → 新規で `C:\ffmpeg\bin` を追加します。既存の設定は残してOKで閉じます。
4. ターミナルを開き直し、`where.exe ffmpeg` と `ffmpeg -version` で場所とバージョンを確認します。

## 使い方

1. Gameplay_Encode.zip を展開します。Pathを設定しない場合は、ffmpeg.exe を Gameplay_Encode.bat と同じフォルダーに置きます。
2. エクスプローラーで録画ファイル（MKV、MP4など）をBATにドロップします。複数選択すると順番に処理します。
3. 最後に Failed: 0 と表示されたら完了です。元動画の隣の「元の名前_analysis」フォルダーに part00.mp4、part01.mp4 … ができます。同名フォルダーがあると _2 などが付きます。元動画は残ります。
4. ボイスチャットや通知の映り込みを確認し、必要なパートだけを手動で共有してください。

## 出力仕様

H.264（libx264、CRF 28、fast、yuv420p）で高さ720px、幅は縦横比に合わせます。音声は先頭の1トラックをAACステレオ64kbpsに変換します。音声なしでも利用できます。字幕は引き継ぎません。分割は時間基準で、容量の上限は保証しません。

## 困ったとき

- FFmpeg not found が出たら、ZIPを展開したか、ffmpeg.exe の場所が正しいか確認してください。
- 変換に失敗したら、空き容量と保存先の書き込み権限を確認してください。失敗したフォルダーには途中のファイルが残る場合があります。
- [既知の問題](https://github.com/sifue/game-movie-endoce-for-analysis/issues)を確認し、未報告なら上のフォームからお知らせください。Issueは公開されます。ユーザー名やフルパスを伏せ、録画そのものは添付しないでください。

