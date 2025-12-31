# GitHub認証エラーの解決方法

## 問題
`Authentication failed` や `401 Bad status code` エラーが発生する場合、GitHubの認証設定が必要です。

## 解決方法

### 方法1: Personal Access Token (PAT) を使用（推奨）

1. **GitHubでPersonal Access Tokenを作成**
   - GitHubにログイン
   - 右上のプロフィールアイコン → Settings
   - 左メニューの「Developer settings」
   - 「Personal access tokens」→「Tokens (classic)」
   - 「Generate new token」→「Generate new token (classic)」
   - トークン名を入力（例: `spectrum-zsh-theme`）
   - 有効期限を選択
   - スコープで `repo` にチェック
   - 「Generate token」をクリック
   - **トークンをコピー**（一度しか表示されません）

2. **Git認証情報を設定**
   ```bash
   # 認証情報ヘルパーを設定
   git config --global credential.helper store
   
   # プッシュを試行（ユーザー名とトークンを入力）
   git push -u origin main
   # Username: tskawai
   # Password: <Personal Access Tokenを貼り付け>
   ```

### 方法2: SSH認証を使用

1. **SSHキーを生成（まだ持っていない場合）**
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   # Enterキーを押してデフォルトの場所に保存
   # パスフレーズを設定（オプション）
   ```

2. **SSHキーをGitHubに追加**
   ```bash
   # 公開鍵を表示
   cat ~/.ssh/id_ed25519.pub
   # 出力をコピー
   ```
   - GitHub → Settings → SSH and GPG keys → New SSH key
   - タイトルを入力
   - コピーした公開鍵を貼り付け
   - 「Add SSH key」をクリック

3. **リモートURLをSSHに変更**
   ```bash
   cd ~/.oh-my-zsh/custom/themes
   git remote set-url origin git@github.com:tskawai/spectrum-zsh-theme.git
   ```

4. **プッシュ**
   ```bash
   git push -u origin main
   ```

### 方法3: GitHub CLIを使用

```bash
# GitHub CLIをインストール（まだの場合）
# Ubuntu/Debian:
sudo apt install gh

# 認証
gh auth login

# プッシュ
git push -u origin main
```

## リポジトリが存在しない場合

GitHubでリポジトリを作成していない場合は、まず作成してください：

1. GitHubにログイン
2. 右上の「+」→「New repository」
3. リポジトリ名: `spectrum-zsh-theme`
4. 「Create repository」をクリック

## 確認コマンド

```bash
# リモートURLを確認
git remote -v

# 認証情報を確認
git config --global credential.helper

# 現在の状態を確認
git status
```

