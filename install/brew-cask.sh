if ! is-macos -o ! is-executable brew; then
  echo "Skipped: Homebrew-Cask"
  return
fi

brew install --cask temurin

# Install packages

apps=(
  alfred
  bettercmdtab
  dash
  dropbox
  google-drive
  kaleidoscope
  slack
  transmit
  vlc

  # quicklook plugins
  qlcolorcode 
  qlstephen 
  qlmarkdown 
  quicklook-json 
  suspicious-package 
  quicklookase 
  quicklook-video
)

brew install --cask "${apps[@]}"

# Install files for devicons/nerdtree integration 
brew install --cask font-inconsolata-nerd-font

# Quick Look Plugins (https://github.com/sindresorhus/quick-look-plugins)
brew install --cask qlcolorcode qlstephen qlmarkdown quicklook-json qlprettypatch quicklook-csv webpquicklook suspicious-package

# Link Hammerspoon config
