# クイックスタートガイド

## GitHubでテーマを公開する（3ステップ）

### ステップ1: GitHubでリポジトリを作成

1. [GitHub](https://github.com)にログイン
2. 右上の「+」→「New repository」
3. リポジトリ名を入力（例: `spectrum-zsh-theme`）
4. 「Create repository」をクリック

### ステップ2: ローカルでGitを初期化してプッシュ

```bash
cd ~/.oh-my-zsh/custom/themes
git init
git add spectrum.zsh-theme README.md install.sh .gitignore
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/your-username/spectrum-zsh-theme.git
git push -u origin main
```

**注意**: `your-username` を実際のGitHubユーザー名に置き換えてください。

### ステップ3: 他のPCでインストール

```bash
# 方法1: セットアップスクリプトを使用（推奨）
git clone https://github.com/your-username/spectrum-zsh-theme.git
cd spectrum-zsh-theme
chmod +x install.sh
./install.sh

# 方法2: 手動インストール
git clone https://github.com/your-username/spectrum-zsh-theme.git
cp spectrum-zsh-theme/spectrum.zsh-theme ~/.oh-my-zsh/custom/themes/
echo 'ZSH_THEME="spectrum"' >> ~/.zshrc
source ~/.zshrc
```

## 更新をプッシュする

```bash
cd ~/.oh-my-zsh/custom/themes
git add spectrum.zsh-theme
git commit -m "Update: テーマの改善"
git push origin main
```

## 他のPCで更新を取得する

```bash
cd ~/spectrum-zsh-theme  # またはクローンしたディレクトリ
git pull origin main
cp spectrum.zsh-theme ~/.oh-my-zsh/custom/themes/
source ~/.zshrc
```

## 詳細な手順

より詳細な手順については、`GITHUB_SETUP.md`を参照してください。

