# GitHubでテーマを公開する手順

このドキュメントでは、Spectrum Zsh ThemeをGitHubで公開し、他のPCでも利用できるようにする手順を説明します。

## 1. GitHubリポジトリの作成

1. [GitHub](https://github.com)にログインします
2. 右上の「+」ボタンをクリックし、「New repository」を選択します
3. リポジトリ名を入力（例: `spectrum-zsh-theme`）
4. 説明を追加（例: "ライトモードとダークモードを自動検出するzshテーマ"）
5. 公開設定を選択（Public または Private）
6. 「Create repository」をクリック

## 2. ローカルでGitリポジトリを初期化

```bash
# テーマディレクトリに移動
cd ~/.oh-my-zsh/custom/themes

# Gitリポジトリを初期化
git init

# 必要なファイルをステージング
git add spectrum.zsh-theme
git add README.md
git add install.sh
git add .gitignore
git add GITHUB_SETUP.md

# 初回コミット
git commit -m "Initial commit: Spectrum Zsh Theme"

# メインブランチを設定（GitHubのデフォルトに合わせる）
git branch -M main
```

## 3. GitHubリポジトリに接続

```bash
# GitHubリポジトリのURLを追加（your-usernameを実際のユーザー名に置き換え）
git remote add origin https://github.com/your-username/spectrum-zsh-theme.git

# リモートリポジトリにプッシュ
git push -u origin main
```

## 4. 他のPCでテーマをインストール

### 方法A: Gitでクローン（推奨）

```bash
# リポジトリをクローン
git clone https://github.com/your-username/spectrum-zsh-theme.git ~/spectrum-zsh-theme

# テーマファイルをコピー
cp ~/spectrum-zsh-theme/spectrum.zsh-theme ~/.oh-my-zsh/custom/themes/

# .zshrcを編集
echo 'ZSH_THEME="spectrum"' >> ~/.zshrc

# 設定を再読み込み
source ~/.zshrc
```

### 方法B: セットアップスクリプトを使用

```bash
# リポジトリをクローン
git clone https://github.com/your-username/spectrum-zsh-theme.git ~/spectrum-zsh-theme

# セットアップスクリプトを実行
cd ~/spectrum-zsh-theme
chmod +x install.sh
./install.sh
```

### 方法C: 直接ダウンロード

```bash
# テーマファイルを直接ダウンロード
curl -o ~/.oh-my-zsh/custom/themes/spectrum.zsh-theme \
  https://raw.githubusercontent.com/your-username/spectrum-zsh-theme/main/spectrum.zsh-theme

# .zshrcを編集
echo 'ZSH_THEME="spectrum"' >> ~/.zshrc

# 設定を再読み込み
source ~/.zshrc
```

## 5. 更新をプッシュする

テーマを更新した場合は、以下のコマンドでGitHubに反映できます：

```bash
# 変更をステージング
git add spectrum.zsh-theme

# コミット
git commit -m "Update: テーマの改善"

# GitHubにプッシュ
git push origin main
```

## 6. 他のPCで更新を取得する

```bash
# リポジトリをクローンしている場合
cd ~/spectrum-zsh-theme
git pull origin main

# テーマファイルを再コピー
cp spectrum.zsh-theme ~/.oh-my-zsh/custom/themes/

# 設定を再読み込み
source ~/.zshrc
```

## 7. リリースの作成（オプション）

GitHubでリリースを作成すると、バージョン管理がしやすくなります：

1. GitHubリポジトリのページで「Releases」をクリック
2. 「Create a new release」をクリック
3. タグ名を入力（例: `v1.0.0`）
4. リリースタイトルと説明を入力
5. 「Publish release」をクリック

## トラブルシューティング

### Git認証エラーが発生する場合

GitHubのPersonal Access Tokenを使用する必要がある場合があります：

```bash
# HTTPSの代わりにSSHを使用
git remote set-url origin git@github.com:your-username/spectrum-zsh-theme.git
```

### ファイルがGitに追加されない場合

`.gitignore`ファイルを確認し、必要なファイルが除外されていないか確認してください。

## 参考リンク

- [GitHub公式ドキュメント](https://docs.github.com/)
- [Oh My Zsh公式ドキュメント](https://ohmyz.sh/)

