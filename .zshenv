# Zsh reads this home-directory file before loading the shared configuration.
export ZDOTDIR="${ZDOTDIR:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"
# An explicit ZDOTDIR can point back to this startup file, even through a symlink.
if [[ -f "$ZDOTDIR/.zshenv" && ! "$ZDOTDIR/.zshenv" -ef "${(%):-%x}" ]]; then
  source "$ZDOTDIR/.zshenv"
fi
