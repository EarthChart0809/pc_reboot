# PC再セットアップ用 VS Code拡張機能インストーラー

このリポジトリは、PC再起動・再セットアップ後に VS Code 拡張機能をまとめて復元するためのものです。  
拡張機能一覧をテキストで管理し、PowerShell スクリプトで一括インストールします。

## 構成ファイル

- [extensions.txt](extensions.txt)  
	インストールする拡張機能 ID の一覧（1行に1つ）
- [install-extensions.ps1](install-extensions.ps1)  
	[extensions.txt](extensions.txt) を読み込み、順番に拡張機能をインストールするスクリプト
- [README.md](README.md)  
	この手順書

## 前提条件

- Windows
- Visual Studio Code インストール済み
- PowerShell 5.1 以上（または PowerShell 7）
- [install-extensions.ps1](install-extensions.ps1) 内の code.cmd パスが実環境と一致していること

## 使い方

1. このフォルダを開く
2. PowerShell をこのフォルダで起動する
3. 必要に応じて、現在のセッションのみ実行ポリシーを緩和する
4. 次のコマンドを実行する

```powershell
powershell -ExecutionPolicy Bypass -File .\install-extensions.ps1
```

5. 完了後、VS Code を再起動する

## スクリプトの動作

[install-extensions.ps1](install-extensions.ps1) は次のルールで処理します。

- [extensions.txt](extensions.txt) を上から順に読み込む
- 空行は無視する
- `#` で始まる行はコメントとして無視する
- 各拡張機能を `--force` オプション付きでインストールする

## 拡張機能リストの編集ルール

[extensions.txt](extensions.txt) は次の形式を推奨します。

- 1行に1つの拡張機能 ID
- コメント行は `#` で開始
- 余計な空白を入れない

記述例:

```txt
# Python
ms-python.python
ms-python.vscode-pylance

# C#
ms-dotnettools.csharp
```

## トラブルシュート

- code.cmd が見つからない  
	[install-extensions.ps1](install-extensions.ps1) 内の code.cmd の絶対パスを、実際のインストール先に合わせて修正してください。
- 実行ポリシーでブロックされる  
	管理者権限ではなく、現在セッションのみ緩和して実行してください。
- 拡張機能 ID エラーになる  
	[extensions.txt](extensions.txt) の ID スペルミスや削除済み拡張機能を確認してください。

## 補足

- `--force` を使っているため、既存拡張機能も再インストールされます。
- 一部拡張機能は初回起動時に追加セットアップが必要な場合があります。