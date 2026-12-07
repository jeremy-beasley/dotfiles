#!/usr/bin/env bash

# Get current dir (so run this script from anywhere)
export DOTFILES_DIR DOTFILES_CACHE DOTFILES_EXTRA_DIR
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
DOTFILES_CACHE="$DOTFILES_DIR/.cache.sh"
DOTFILES_EXTRA_DIR="$HOME/.extra"

# Source common functions
. "$DOTFILES_DIR/system/.function"
. "$DOTFILES_DIR/system/.function.macos"
. "$DOTFILES_DIR/system/.function_fs"

# Update dotfiles from github repo 
if is-executable git -a -d "$DOTFILES_DIR/.git"; then git --work-tree="$DOTFILES_DIR" --git-dir="$DOTFILES_DIR/.git" pull origin master; fi

# Symlink helper: link <repo-relative source> <absolute target>
link() { mkdir -p "$(dirname "$2")" && ln -sfnv "$DOTFILES_DIR/$1" "$2"; }

# Create symlinks from repo to where the tools expect them
link system/.inputrc                  ~/.inputrc
link system/.gemrc                    ~/.gemrc
link system/.tmux.conf                ~/.tmux.conf
link system/.condarc                  ~/.condarc
link system/.ctags                    ~/.ctags
link system/.zshrc                    ~/.zshrc
link git/.gitconfig                   ~/.gitconfig
link git/.gitignore_global            ~/.gitignore_global
link vim/.vimrc                       ~/.vimrc
link system/.asciinema_config         ~/.config/asciinema/config
link ghostty/config.ghostty           "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
link ghostty/themes                   ~/.config/ghostty/themes

# Configure vim with vim-plug and initialize plugins
# Fetch vim-plug if missing
if [ ! -f "$HOME/.vim/autoload/plug.vim" ]; then
	curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    	https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi
# Install plugins
vim +PlugInstall

# Homebrew + packages (see Brewfile)
if is-macos; then
  is-executable brew || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null)"
  brew bundle --file "$DOTFILES_DIR/Brewfile"
fi

# Node (nvm)
. "$DOTFILES_DIR/install/npm.sh"

# Run tests
if is-executable bats; then bats test/*.bats; else echo "Skipped: tests (missing: bats)"; fi

# Install extra stuff
if [ -d "$DOTFILES_EXTRA_DIR" -a -f "$DOTFILES_EXTRA_DIR/install.sh" ]; then
  . "$DOTFILES_EXTRA_DIR/install.sh"
fi
