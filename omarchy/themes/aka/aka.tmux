# aka.tmux: aka palette for tmux, with a red header whenever you're on another machine.
# Source this as the LAST line of ~/.tmux.conf (after tpm), so no theme plugin overrides it.
#
# Two cases are covered:
#   1. tmux runs here and you ssh inside a pane  -> header turns red while that pane runs ssh
#   2. tmux itself runs on a remote machine        -> that tmux's header is always red

# Palette (aka colors.toml).
# Plain style options take colors as-is. Anything tmux treats as a format (status-left,
# status-right, window formats, or a style containing #{...}) needs "##", or tmux reads
# #D, #F and similar as format variables. Hence two sets.
RED="#B14242"
OXBLOOD="#3A1D1D"
INK="#0D0D0D"
TEXT="#D5D5D5"
BRIGHT="#F5F5F5"
MUTED="#5A5A5A"

F_RED="##B14242"
F_OXBLOOD="##3A1D1D"
F_INK="##0D0D0D"
F_TEXT="##D5D5D5"
F_BRIGHT="##F5F5F5"
F_MUTED="##5A5A5A"

set -g status-position top
set -g status-justify centre
set -g status-interval 2            # re-check the active pane's command every 2s
set -g status-left-length 60
set -g status-right-length 80

# Truecolor in Ghostty (and anything else advertising RGB)
set -g default-terminal "tmux-256color"
set -as terminal-features ",xterm-ghostty:RGB,xterm-256color:RGB"

# True when the active pane's foreground program is ssh (or mosh)
SSH_PANE="#{m/r:^(ssh|mosh-client)$,#{pane_current_command}}"

# Case 1: the whole bar flips to red while the active pane is in ssh.
# pane_title is usually user@host, because the remote shell sets the terminal title.
set -g status-style "#{?#{E:SSH_PANE},bg=${F_RED} fg=${F_BRIGHT},bg=${F_INK} fg=${F_TEXT}}"
set -g status-left  "#{?#{E:SSH_PANE},#[bold] ⇄ #{pane_title} #[nobold],#[fg=${F_MUTED}] #S }"
set -g status-right "#{?#{E:SSH_PANE},#[bold]REMOTE #[nobold],#[fg=${F_MUTED}]#H }%a %H:%M "

set -g window-status-format         " #I #W "
set -g window-status-current-format "#{?#{E:SSH_PANE},#[bg=${F_OXBLOOD}],#[fg=${F_RED}]#[bold]} #I #W "

set -g pane-border-style        "fg=${MUTED}"
set -g pane-active-border-style "fg=${RED}"
set -g message-style            "bg=${RED} fg=${BRIGHT}"
set -g mode-style               "bg=${RED} fg=${BRIGHT}"

# Case 2: this tmux server is running on a machine you reached over ssh.
if-shell 'test -n "$SSH_CONNECTION"' {
  set -g status-style "bg=${OXBLOOD} fg=${BRIGHT}"
  set -g status-left  "#[bg=${F_RED}]#[bold] ⇄ #H #[default] #S "
  set -g status-right "#[fg=${F_RED}]#[bold]REMOTE #[default]%a %H:%M "
  set -g window-status-current-format "#[bg=${F_RED}]#[bold] #I #W "
  set -g pane-active-border-style "fg=${BRIGHT}"
}
