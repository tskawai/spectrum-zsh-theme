# GitHubへのプッシュ手順（解決済み）

## 現在の状態
- ✅ リモートURLをSSHに変更済み: `git@github.com:tskawai/spectrum-zsh-theme.git`
- ✅ ファイルをコミット済み
- ⚠️ リポジトリがGitHubに存在しない、またはSSHキーが登録されていない可能性

## 解決手順

### ステップ1: GitHubでリポジトリを作成

1. [GitHub](https://github.com)にログイン
2. 右上の「+」→「New repository」
3. リポジトリ名: `spectrum-zsh-theme`
4. 説明: "ライトモードとダークモードを自動検出するzshテーマ"
5. Public または Private を選択
6. **「Initialize this repository with a README」のチェックを外す**（既にローカルにファイルがあるため）
7. 「Create repository」をクリック

### ステップ2: SSHキーをGitHubに登録

1. **公開鍵をコピー**
   ```bash
   cat ~/.ssh/id_ed25519.pub
   ```
   出力例:
   ```
   ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO/hxoS6IciTGlkbywxV65QnMUoUqvziDzrpBmthzId7 salmon@nucbox
   ```

2. **GitHubにSSHキーを追加**
   - GitHub → Settings → SSH and GPG keys
   - 「New SSH key」をクリック
   - Title: `nucbox`（任意の名前）
   - Key: 上記でコピーした公開鍵を貼り付け
   - 「Add SSH key」をクリック

### ステップ3: プッシュ

```bash
cd ~/.oh-my-zsh/custom/themes
git push -u origin main
```

## 代替方法: Personal Access Tokenを使用

SSHがうまくいかない場合は、HTTPS + Personal Access Tokenを使用できます：

1. **Personal Access Tokenを作成**
   - GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
   - 「Generate new token (classic)」
   - Note: `spectrum-zsh-theme`
   - Expiration: 適切な期間を選択
   - Scopes: `repo` にチェック
   - 「Generate token」をクリック
   - **トークンをコピー**（一度しか表示されません）

2. **リモートURLをHTTPSに変更**
   ```bash
   cd ~/.oh-my-zsh/custom/themes
   git remote set-url origin https://github.com/tskawai/spectrum-zsh-theme.git
   ```

3. **認証情報を設定**
   ```bash
   git config --global credential.helper store
   ```

4. **プッシュ（トークンをパスワードとして使用）**
   ```bash
   git push -u origin main
   # Username: tskawai
   # Password: <Personal Access Tokenを貼り付け>
   ```

## 確認コマンド

```bash
# リモートURLを確認
git remote -v

# コミット履歴を確認
git log --oneline

# 現在の状態を確認
git status
```

