if ! is-executable brew -o ! is-executable git; then
  echo "Skipped: node (missing: brew and/or git)"
  return
fi

export DOTFILES_BREW_PREFIX_NVM=`brew --prefix nvm`
set-config "DOTFILES_BREW_PREFIX_NVM" "$DOTFILES_BREW_PREFIX_NVM" "$DOTFILES_CACHE"

. "${DOTFILES_DIR}/system/.nvm"
nvm install --lts
