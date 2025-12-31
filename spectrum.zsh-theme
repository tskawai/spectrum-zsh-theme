# ============================================================================
# Oh My Zsh テーマ: spectrum
# ============================================================================
# 概要:
#   ライトモードとダークモードを自動検出して色を切り替える
#   洗練されたzshプロンプトテーマ
#   未来的でエレガントなデザインを実現
#
# 主な特徴:
#   - ライトモードとダークモードの自動検出
#   - 各モードに最適化されたカラースキーム
#   - 箱型の美しいプロンプトデザイン
#   - Git、Ruby、Python仮想環境などの情報を表示
#   - UTF-8対応の美しい罫線文字を使用
#
# 制限事項:
#   - UTF-8非対応環境では代替文字を使用
#   - ターミナルがCOLORFGBG環境変数をサポートしている必要がある
# ============================================================================

# ライトモード/ダークモード検出関数
# COLORFGBG環境変数またはターミナルの背景色をチェックしてモードを判定
function _detect_color_mode {
  local bg_color
  
  # COLORFGBG環境変数から背景色を取得（形式: "前景色;背景色"）
  if [[ -n "$COLORFGBG" ]]; then
    bg_color=${COLORFGBG##*;}
    # 背景色が15（白）に近い場合はライトモード、0（黒）に近い場合はダークモード
    if (( bg_color >= 8 )); then
      echo "light"
    else
      echo "dark"
    fi
  # macOSの場合、システム設定をチェック
  elif [[ "$OSTYPE" == darwin* ]] && command -v defaults >/dev/null 2>&1; then
    local interface_style=$(defaults read -g AppleInterfaceStyle 2>/dev/null)
    if [[ "$interface_style" == "Dark" ]]; then
      echo "dark"
    else
      echo "light"
    fi
  # デフォルトはダークモードと仮定
  else
    echo "dark"
  fi
}

# カラーモードに応じた色設定関数
# ライトモードとダークモードで異なる色を設定
function _setup_colors {
  local color_mode=$(_detect_color_mode)
  
  if [[ "$color_mode" == "light" ]]; then
    # ライトモード用の色設定（背景が明るいため、暗めの色を使用）
    # コントラストを保つために濃い色を使用
    typeset -g PR_RED="%{$terminfo[bold]$fg[red]%}"
    typeset -g PR_LIGHT_RED="%{$fg[red]%}"
    # きれいなグリーン色を使用（256色カラーコード46を使用）
    typeset -g PR_GREEN="%{$terminfo[bold]%}%F{46}"
    typeset -g PR_LIGHT_GREEN="%F{46}"
    # レモン色のような明るい黄色を使用（256色カラーコード226を使用）
    typeset -g PR_YELLOW="%{$terminfo[bold]%}%F{226}"
    typeset -g PR_LIGHT_YELLOW="%F{226}"
    # 濃い青を使用
    typeset -g PR_BLUE="%{$terminfo[bold]$fg[blue]%}"
    typeset -g PR_LIGHT_BLUE="%{$fg[blue]%}"
    # 濃いマゼンタを使用
    typeset -g PR_MAGENTA="%{$terminfo[bold]$fg[magenta]%}"
    typeset -g PR_LIGHT_MAGENTA="%{$fg[magenta]%}"
    # 濃いシアンを使用
    typeset -g PR_CYAN="%{$terminfo[bold]$fg[cyan]%}"
    typeset -g PR_LIGHT_CYAN="%{$fg[cyan]%}"
    # 黒を使用（ライトモードでは白背景に対して黒が最適）
    typeset -g PR_WHITE="%{$terminfo[bold]$fg[black]%}"
    typeset -g PR_LIGHT_WHITE="%{$fg[black]%}"
    # 濃いグレーを使用（ライトモードで見やすい）
    typeset -g PR_GREY="%{$terminfo[bold]$fg[black]%}"
    typeset -g PR_LIGHT_GREY="%{$fg[black]%}"
    # @マークの色（ライトモードではきれいな赤色、256色カラーコード196を使用）
    typeset -g PR_AT_SIGN="%F{196}"
  else
    # ダークモード用の色設定（背景が暗いため、明るめの色を使用）
    # コントラストを保つために明るい色を使用
    typeset -g PR_RED="%{$terminfo[bold]$fg[red]%}"
    typeset -g PR_LIGHT_RED="%{$fg[red]%}"
    # きれいなグリーン色を使用（256色カラーコード46を使用）
    typeset -g PR_GREEN="%{$terminfo[bold]%}%F{46}"
    typeset -g PR_LIGHT_GREEN="%F{46}"
    # レモン色のような明るい黄色を使用（256色カラーコード226を使用）
    typeset -g PR_YELLOW="%{$terminfo[bold]%}%F{226}"
    typeset -g PR_LIGHT_YELLOW="%F{226}"
    # 明るい青を使用
    typeset -g PR_BLUE="%{$terminfo[bold]$fg[blue]%}"
    typeset -g PR_LIGHT_BLUE="%{$fg[blue]%}"
    # 明るいマゼンタを使用
    typeset -g PR_MAGENTA="%{$terminfo[bold]$fg[magenta]%}"
    typeset -g PR_LIGHT_MAGENTA="%{$fg[magenta]%}"
    # 明るいシアンを使用（ダークモードで美しい）
    typeset -g PR_CYAN="%{$terminfo[bold]$fg[cyan]%}"
    typeset -g PR_LIGHT_CYAN="%{$fg[cyan]%}"
    # 白を使用（ダークモードでは黒背景に対して白が最適）
    typeset -g PR_WHITE="%{$terminfo[bold]$fg[white]%}"
    typeset -g PR_LIGHT_WHITE="%{$fg[white]%}"
    # 明るいグレーを使用（ダークモードで見やすい）
    typeset -g PR_GREY="%{$terminfo[bold]$fg[grey]%}"
    typeset -g PR_LIGHT_GREY="%{$fg[grey]%}"
    # @マークの色（ダークモードではきれいな赤色、256色カラーコード196を使用）
    typeset -g PR_AT_SIGN="%F{196}"
  fi
}

# プロンプト表示前の処理関数
# ターミナル幅に応じてプロンプトのレイアウトを調整
# カラーモードの再検出も行う
function theme_precmd {
  # カラーモードを再検出して色を更新（ターミナル設定が変更された場合に対応）
  _setup_colors
  
  local TERMWIDTH=$(( COLUMNS - ${ZLE_RPROMPT_INDENT:-1} ))

  PR_FILLBAR=""
  PR_PWDLEN=""

  # 各要素のサイズを計算
  local promptsize=${#${(%):---(%n@%m:%l)---()--}}
  local rubypromptsize=${#${(%)$(ruby_prompt_info)}}
  local pwdsize=${#${(%):-%~}}
  local venvpromptsize=$((${#$(virtualenv_prompt_info)}))
  local condapromptsize=$((${#$(conda_prompt_info)}))

  # パスが長すぎる場合は切り詰める
  if (( promptsize + rubypromptsize + pwdsize + venvpromptsize + condapromptsize > TERMWIDTH )); then
    (( PR_PWDLEN = TERMWIDTH - promptsize ))
  elif [[ "${langinfo[CODESET]}" = UTF-8 ]]; then
    # UTF-8対応の場合は美しい罫線文字を使用
    PR_FILLBAR="\${(l:$(( TERMWIDTH - (promptsize + rubypromptsize + pwdsize + venvpromptsize + condapromptsize ) ))::${PR_HBAR}:)}"
  else
    # UTF-8非対応の場合は代替文字を使用
    PR_FILLBAR="${PR_SHIFT_IN}\${(l:$(( TERMWIDTH - (promptsize + rubypromptsize + pwdsize + venvpromptsize + condapromptsize ) ))::${altchar[q]:--}:)}${PR_SHIFT_OUT}"
  fi
}

# コマンド実行前の処理関数
# screenセッションでターミナルタイトルを更新
function theme_preexec {
  setopt local_options extended_glob
  if [[ "$TERM" = "screen" ]]; then
    # コマンド名を抽出してタイトルに設定
    local CMD=${1[(wr)^(*=*|sudo|-*)]}
    echo -n "\ek$CMD\e\\"
  fi
}

# zshフックの設定
# プロンプト表示前とコマンド実行前にフック関数を登録
autoload -U add-zsh-hook
add-zsh-hook precmd  theme_precmd
add-zsh-hook preexec theme_preexec

# プロンプト設定の準備

# プロンプトの変数展開を有効化（必須）
setopt prompt_subst

# カラー設定の初期化
# ライトモードとダークモードを自動検出して色を設定
autoload zsh/terminfo

# 初期カラー設定（初回読み込み時）
_setup_colors

# 色リセット
PR_NO_COLOUR="%{$terminfo[sgr0]%}"

# Gitプロンプトの設定（ライトモード/ダークモード対応）
# カラーモードに応じて見やすい色でGitの状態を表示
ZSH_THEME_GIT_PROMPT_PREFIX=" on %F{46}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY=""
ZSH_THEME_GIT_PROMPT_CLEAN=""

# Gitステータスアイコンの色設定（ライトモード/ダークモードに最適化）
# 各モードで適切なコントラストを保つ
ZSH_THEME_GIT_PROMPT_ADDED="%F{46} %{%G✚%}%f"
ZSH_THEME_GIT_PROMPT_MODIFIED="%{$fg[blue]%} %{%G✹%}"
ZSH_THEME_GIT_PROMPT_DELETED="%{$fg[red]%} %{%G✖%}"
ZSH_THEME_GIT_PROMPT_RENAMED="%{$fg[magenta]%} %{%G➜%}"
ZSH_THEME_GIT_PROMPT_UNMERGED="%{$fg[yellow]%} %{%G═%}"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg[cyan]%} %{%G✭%}"

# 罫線文字の設定
# UTF-8対応の場合は美しい罫線文字を使用、非対応の場合は代替文字を使用
if [[ "${langinfo[CODESET]}" = UTF-8 ]]; then
  PR_SET_CHARSET=""
  PR_HBAR="─"      # 水平線
  PR_ULCORNER="┌"  # 左上角
  PR_LLCORNER="└"  # 左下角
  PR_LRCORNER="┘"  # 右下角
  PR_URCORNER="┐"  # 右上角
else
  # UTF-8非対応環境用の代替文字設定
  typeset -g -A altchar
  set -A altchar ${(s..)terminfo[acsc]}
  PR_SET_CHARSET="%{$terminfo[enacs]%}"
  PR_SHIFT_IN="%{$terminfo[smacs]%}"
  PR_SHIFT_OUT="%{$terminfo[rmacs]%}"
  PR_HBAR="${PR_SHIFT_IN}${altchar[q]:--}${PR_SHIFT_OUT}"
  PR_ULCORNER="${PR_SHIFT_IN}${altchar[l]:--}${PR_SHIFT_OUT}"
  PR_LLCORNER="${PR_SHIFT_IN}${altchar[m]:--}${PR_SHIFT_OUT}"
  PR_LRCORNER="${PR_SHIFT_IN}${altchar[j]:--}${PR_SHIFT_OUT}"
  PR_URCORNER="${PR_SHIFT_IN}${altchar[k]:--}${PR_SHIFT_OUT}"
fi

# タイトルバーの設定
# ターミナルタイプに応じてタイトルバーのテキストを設定
case $TERM in
  xterm*)
    # xterm系ターミナル用のタイトルバー設定
    PR_TITLEBAR=$'%{\e]0;%(!.-=*[ROOT]*=- | .)%n@%m:%~ | ${COLUMNS}x${LINES} | %y\a%}'
    ;;
  screen)
    # screenセッション用のタイトルバー設定
    PR_TITLEBAR=$'%{\e_screen \005 (\005t) | %(!.-=[ROOT]=- | .)%n@%m:%~ | ${COLUMNS}x${LINES} | %y\e\\%}'
    ;;
  *)
    # その他のターミナルではタイトルバーを設定しない
    PR_TITLEBAR=""
    ;;
esac

# screenタイトルの設定
# screenセッションで使用するタイトルを設定
if [[ "$TERM" = "screen" ]]; then
  PR_STITLE=$'%{\ekzsh\e\\%}'
else
  PR_STITLE=""
fi

# プロンプトの設定（ライトモード/ダークモード対応の洗練されたデザイン）
# エレガントでクリアな見た目を実現
# カラーモードに応じて自動的に色が切り替わります
# 罫線部分は黄色で表示
PROMPT='${PR_SET_CHARSET}${PR_STITLE}${(e)PR_TITLEBAR}\
${PR_YELLOW}${PR_ULCORNER}${PR_HBAR}${PR_LIGHT_GREY}(\
%F{117}%${PR_PWDLEN}<...<%~%<<%f\
${PR_LIGHT_GREY})$(virtualenv_prompt_info)$(ruby_prompt_info)$(conda_prompt_info)${PR_YELLOW}${PR_HBAR}${PR_HBAR}${(e)PR_FILLBAR}${PR_HBAR}${PR_LIGHT_GREY}(\
%F{129}%(!.%SROOT%s.%n)%f${PR_AT_SIGN}@%F{129}%m:%l%f\
${PR_LIGHT_GREY})${PR_YELLOW}${PR_HBAR}${PR_URCORNER}\

${PR_YELLOW}${PR_LLCORNER}${PR_LIGHT_YELLOW}${PR_HBAR}(\
%F{208}%D{%H:%M}%f\
${PR_LIGHT_CYAN}%{$reset_color%}$(git_prompt_info)$(git_prompt_status)${PR_LIGHT_YELLOW})${PR_YELLOW}\
➤${PR_NO_COLOUR} '

# 右側プロンプト（RPROMPT）の設定
# 終了コードが0より大きい場合に表示（ライトモード/ダークモード対応）
# 罫線部分は黄色で表示
return_code="%(?..%{$fg[red]%}%? ↵ %{$reset_color%})"
RPROMPT=' $return_code${PR_LIGHT_YELLOW}\
(%F{218}%D{%b%d日(%a)}%f)${PR_HBAR}${PR_YELLOW}${PR_LRCORNER}${PR_NO_COLOUR}'

# 継続プロンプト（PS2）の設定
# 複数行入力時に表示されるプロンプト（ライトモード/ダークモード対応）
# 罫線部分は黄色で表示
PS2='${PR_YELLOW}${PR_HBAR}\
${PR_LIGHT_YELLOW}${PR_HBAR}(\
${PR_LIGHT_GREEN}%_${PR_LIGHT_YELLOW})${PR_HBAR}\
${PR_YELLOW}${PR_HBAR}${PR_NO_COLOUR} '
