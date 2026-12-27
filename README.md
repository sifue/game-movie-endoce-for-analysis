# Game Movie Encode for Analysis

ゲームの録画をChatGPT-6.3-Astraで振り返るためのWindows用バッチです。FFmpegで720p・15fpsのMP4に変換し、約10分ごとに分割します。処理はPC内で完結します。動画の自動送信はありません。

**[ZIPをダウンロード](https://github.com/sifue/game-movie-endoce-for-analysis/raw/refs/heads/main/Deadlock_Encode.zip)** · [BATの中身](Deadlock_Encode.bat) · [不具合を報告](https://github.com/sifue/game-movie-endoce-for-analysis/issues/new?template=bug.yml)

## 使い方

1. ZIPを展開します。[FFmpeg](https://ffmpeg.org/download.html#build-windows) のWindowsビルドから ffmpeg.exe を取り出して Deadlock_Encode.bat と同じフォルダーに置きます。PATHに設定済みなら不要です。
2. エクスプローラーで録画ファイル（MKV、MP4など）をBATにドロップします。複数選択すると順番に処理します。
3. 最後に Failed: 0 と表示されたら完了です。元動画の隣の「元の名前_analysis」フォルダーに part00.mp4、part01.mp4 … ができます。同名フォルダーがあると _2 などが付きます。元動画は残ります。
4. ボイスチャットや通知の映り込みを確認し、必要なパートだけを手動で共有してください。

## 出力仕様

H.264（libx264、CRF 28、fast、yuv420p）で高さ720px、幅は縦横比に合わせます。音声は先頭の1トラックをAACステレオ64kbpsに変換します。音声なしでも利用できます。字幕は引き継ぎません。分割は時間基準で、容量の上限は保証しません。

## 困ったとき

- FFmpeg not found が出たら、ZIPを展開したか、ffmpeg.exe の場所が正しいか確認してください。
- 変換に失敗したら、空き容量と保存先の書き込み権限を確認してください。失敗したフォルダーには途中のファイルが残る場合があります。
- [既知の問題](https://github.com/sifue/game-movie-endoce-for-analysis/issues)を確認し、未報告なら上のフォームからお知らせください。Issueは公開されます。ユーザー名やフルパスを伏せ、録画そのものは添付しないでください。
