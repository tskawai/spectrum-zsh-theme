#!/bin/bash

# Spectrum Zsh Theme インストールスクリプト
# このスクリプトは、Spectrum Zsh ThemeをOh My Zshにインストールします

set -e

# 色の定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# ログ関数
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Oh My Zshの確認
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    log_error "Oh My Zshがインストールされていません。"
    log_info "まずOh My Zshをインストールしてください: https://ohmyz.sh/"
    exit 1
fi

log_info "Oh My Zshが見つかりました"

# テーマディレクトリの確認と作成
THEME_DIR="$HOME/.oh-my-zsh/custom/themes"
if [ ! -d "$THEME_DIR" ]; then
    log_info "テーマディレクトリを作成中..."
    mkdir -p "$THEME_DIR"
fi

# テーマファイルのコピー
THEME_FILE="spectrum.zsh-theme"
if [ -f "$THEME_FILE" ]; then
    log_info "テーマファイルをコピー中..."
    cp "$THEME_FILE" "$THEME_DIR/"
    log_info "テーマファイルを $THEME_DIR/ にコピーしました"
else
    log_error "テーマファイル ($THEME_FILE) が見つかりません"
    exit 1
fi

# .zshrcのバックアップ
ZSHRC="$HOME/.zshrc"
if [ -f "$ZSHRC" ]; then
    log_info ".zshrcのバックアップを作成中..."
    cp "$ZSHRC" "${ZSHRC}.backup.$(date +%Y%m%d_%H%M%S)"
    log_info ".zshrcのバックアップを作成しました"
fi

# .zshrcにテーマ設定を追加
if grep -q "ZSH_THEME=" "$ZSHRC" 2>/dev/null; then
    log_info ".zshrcのテーマ設定を更新中..."
    # 既存のZSH_THEME設定を置き換え
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        sed -i '' 's/^ZSH_THEME=.*/ZSH_THEME="spectrum"/' "$ZSHRC"
    else
        # Linux
        sed -i 's/^ZSH_THEME=.*/ZSH_THEME="spectrum"/' "$ZSHRC"
    fi
    log_info "テーマ設定を更新しました"
else
    log_info ".zshrcにテーマ設定を追加中..."
    echo '' >> "$ZSHRC"
    echo '# Spectrum Zsh Theme' >> "$ZSHRC"
    echo 'ZSH_THEME="spectrum"' >> "$ZSHRC"
    log_info "テーマ設定を追加しました"
fi

log_info "インストールが完了しました！"
log_warn "新しいシェルセッションを開始するか、以下のコマンドを実行してください:"
echo "  source ~/.zshrc"

