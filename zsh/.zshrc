# ─────── PATH Setup ───────

# Oh My Zsh install path
export ZSH="$HOME/.oh-my-zsh"

# ─────── Plugin Auto-Installer ───────

# Auto-install zsh plugins if missing
ZSH_CUSTOM_PLUGINS="$ZSH/custom/plugins"

mkdir -p "$ZSH_CUSTOM_PLUGINS"

# zsh-autosuggestions
if [[ ! -d "$ZSH_CUSTOM_PLUGINS/zsh-autosuggestions" ]]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions.git  "$ZSH_CUSTOM_PLUGINS/zsh-autosuggestions"
fi

# zsh-syntax-highlighting
if [[ ! -d "$ZSH_CUSTOM_PLUGINS/zsh-syntax-highlighting" ]]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git  "$ZSH_CUSTOM_PLUGINS/zsh-syntax-highlighting"
fi


# ─────── Theme & Plugins ───────

ZSH_THEME="robbyrussell"
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)


# ─────── OMZ Config ───────

ENABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="true"

source $ZSH/oh-my-zsh.sh


# ─────── Aliases ───────
source "$HOME/.sdkman/bin/sdkman-init.sh"

#. "$HOME/.local/bin/env"
