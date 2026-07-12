if ! is-macos -o ! is-executable brew; then
  echo "Skipped: gem"
  return
fi

brew install gpg2


rvm install 3.3
rvm use 3.3 --default

gem install lunchy
gem install pygmentize
