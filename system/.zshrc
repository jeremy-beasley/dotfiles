# ~/.zshrc — zsh only. Machine-specific bits go in ~/.extra/runcom/*.sh

# --- Locate dotfiles -------------------------------------------------------
DOTFILES_DIR="${${(%):-%x}:A:h:h}"          # resolves the ~/.zshrc symlink
[[ -d $DOTFILES_DIR ]] || DOTFILES_DIR="$HOME/.dotfiles"
DOTFILES_EXTRA_DIR="$HOME/.extra"
export DOTFILES_DIR DOTFILES_EXTRA_DIR

[[ -f $DOTFILES_DIR/.cache.sh ]] && . "$DOTFILES_DIR/.cache.sh"

# --- PATH ------------------------------------------------------------------
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
for d in "$HOME/.local/bin" "$HOME/.grok/bin" "$HOME/.antigravity/antigravity/bin" "$HOME/.cargo/bin"; do
  [[ -d $d ]] && PATH="$d:$PATH"
done
[[ -d $HOME/.grok/completions/zsh ]] && fpath=("$HOME/.grok/completions/zsh" $fpath)
export PATH

# --- Dotfiles (order matters) ----------------------------------------------
for f in "$DOTFILES_DIR"/system/.{function,function_*,env,alias,nvm,rvm}; do
  [[ -f $f ]] && . "$f"
done
if is-macos; then
  for f in "$DOTFILES_DIR"/system/.{env,alias,function}.macos; do
    [[ -f $f ]] && . "$f"
  done
elif is-linux; then
  for f in "$DOTFILES_DIR"/system/.{env,alias,function}.linux; do
    [[ -f $f ]] && . "$f"
  done
fi
unset f d

# Machine-specific extras (untracked)
for f in "$DOTFILES_EXTRA_DIR"/runcom/*.sh(N); do . "$f"; done
unset f

# --- History ---------------------------------------------------------------
mkdir -p ~/.cache/zsh
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.cache/zsh/history

# --- Completion ------------------------------------------------------------
autoload -U colors
autoload -U compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)               # include hidden files
(( $+commands[ng] )) && source <(ng completion script)

# --- vi mode ---------------------------------------------------------------
bindkey -v
export KEYTIMEOUT=1
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -v '^?' backward-delete-char

# Cursor shape per vi mode (DECSCUSR: 2 = steady block, 5 = blinking bar)
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]] || [[ $1 = 'block' ]]; then
    echo -ne '\e[2 q'
  else
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select
zle-line-init() { zle -K viins; echo -ne '\e[5 q' }
zle -N zle-line-init
echo -ne '\e[5 q'
preexec() { echo -ne '\e[5 q' }

setopt AUTO_CD

# --- fzf / ripgrep ---------------------------------------------------------
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh
is-linux && (( $+commands[fzf] )) && source <(fzf --zsh)
# Ctrl-R is taken by a global macOS shortcut: move fzf history search to Ctrl-F
# and restore zsh's built-in incremental search on Ctrl-R.
if (( $+widgets[fzf-history-widget] )); then
  for m in viins vicmd; do
    bindkey -M $m '^F' fzf-history-widget
    bindkey -M $m '^R' history-incremental-search-backward
  done
  unset m
fi
if (( $+commands[rg] )); then
  export FZF_DEFAULT_COMMAND='rg --files'
  export FZF_DEFAULT_OPTS='-m'
fi

# --- Prompt ----------------------------------------------------------------
(( $+commands[starship] )) && eval "$(starship init zsh)"

# --- Omarchy tools (Linux): what Omarchy's bash setup does, for zsh --------
if is-linux; then
  (( $+commands[mise] )) && eval "$(mise activate zsh)"
  (( $+commands[zoxide] )) && eval "$(zoxide init zsh --cmd cd)"
  # Keep Omarchy's claude/codex account switchers first on PATH, after mise changes it
  _omarchy_agent_accounts_first() {
    local d="$HOME/.local/state/omarchy/agent-accounts/bin"
    [[ -d $d ]] && path=("$d" ${path:#$d})
  }
  precmd_functions+=(_omarchy_agent_accounts_first)
  _omarchy_agent_accounts_first
fi

# --- tmux: attach/create a session if not already inside one (Mac only) ----
if is-macos && [[ -z $TMUX ]]; then tat; fi
