These are my dotfiles. Take anything you want, but at your own risk. It targets macOS systems. 

Shout out to Lars Kappert for his excellent [intro to dotfiles](https://medium.com/@webprolific/getting-started-with-dotfiles-43c3602fd789). Borrowed heavily from his thinking and [his code](https://github.com/webpro/dotfiles).

# .files

````
.
├── Brewfile              # brew formulae + casks (brew bundle)
├── bin/                  # dotfiles, tat, term-notify, xmlrss
├── claude/themes/        # detach theme for Claude Code (pick it with /theme)
├── ghostty/              # Ghostty config, detach-night theme, icons
├── git/                  # .gitconfig, .gitignore_global
├── install/npm.sh        # node via nvm
├── install.sh            # symlinks, vim-plug, brew bundle, npm, tests
├── nvim/                 # LazyVim, same setup as Omarchy, plus detach
├── omarchy/themes/       # aka theme for Omarchy (Linux), plus aka.tmux
├── macos/                # defaults.sh, dock.sh, iterm prefs
├── remote-install.sh
├── system/               # zsh/tmux/starship config, aliases, functions, env
├── test/                 # bats tests (also run in CI)
└── vim/.vimrc            # old Vim setup; vim/colors is shared with Neovim
````

- - - -

### install.sh
Run from anywhere (it does not `git pull`; update the repo yourself first). It:

1. Sources common functions from `system/`.
2. Symlinks config into place (`~/.zshrc`, `~/.tmux.conf`, `~/.vimrc`, git, Ghostty, ...).
3. Sets up vim-plug and installs vim plugins.
4. Installs Homebrew if missing and runs `brew bundle` on the `Brewfile`.
5. Installs node (LTS) via nvm.
6. Runs the bats tests, then any `~/.extra/install.sh`.

### system/
zsh only. `.zshrc` loads, in order, `.function*`, `.env`, `.alias`, `.nvm`, `.rvm`, the `*.macos` or `*.linux` variants, then `~/.extra/runcom/*.sh` for anything machine-specific (kept out of the repo).
- On Omarchy, link it by hand (`ln -s ~/.dotfiles/system/.zshrc ~/.zshrc`) rather than running `install.sh`. The `*.linux` files and the end of `.zshrc` bring over what Omarchy only sets up for bash: its PATH, aliases, mise, zoxide and fzf. tmux starts on its own only on the Mac.
- `.alias*`, `.function*`, `.env`: shortcuts, helpers, environment.
- `.tmux.conf`: tmux config, dark only, colors match the Ghostty theme `detach-night`.
- `.tmux.conf.linux`: the same bindings and plugins for Omarchy, without colors. Source it from `~/.config/tmux/tmux.conf`, before the theme's tmux file.
- `starship.toml`: prompt (via `STARSHIP_CONFIG`).

### bin/
- `dotfiles`: `clean`, `dock`, `edit`, `macos`, `test`, `update`.
- `tat`: attach/create a tmux session named after the current directory.
- `term-notify`: send a desktop notification through the terminal (Ghostty), tmux-aware. Used by Claude Code hooks.

### macos/
`defaults.sh` and `dock.sh`, heavily inspired by [Mathias Bynens](https://github.com/mathiasbynens/dotfiles/blob/master/.macos).

- - - -

# Installation

Homebrew is installed automatically if missing

On a sparkling fresh installation of macOS:

    sudo softwareupdate -i -a
    xcode-select --install

Install the dotfiles with either Git or curl:

### Clone with Git

    git clone https://github.com/jeremybeasley/dotfiles.git ~/.dotfiles
    source ~/.dotfiles/install.sh
	
- - - -

# Usage

## The `dotfiles` command

    $ dotfiles help
    Usage: dotfiles <command>
    
    Commands:
       clean            Clean up caches (brew, npm)
       dock             Apply macOS Dock settings
       edit             Open dotfiles in IDE (ws) and Git GUI (stree)
       help             This help message
       macos            Apply macOS system defaults
       test             Run tests
       update           Update packages and pkg managers (OS, brew, npm)

