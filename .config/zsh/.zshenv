# Shared environment for interactive and noninteractive Zsh sessions.
# ---------- XDG base directories -------
# Default config, cache, data, and state locations
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# ---------- Editor -----------
# Default editor used by git, crontab, etc.
export EDITOR="nvim"
export VISUAL="nvim"

# ---------- GPG ----------
if [[ -n ${TTY:-} ]]; then
  export GPG_TTY="$TTY"
fi

# ---------- PATH ----------
# Personal binaries/scripts
export PATH="$HOME/.local/bin:$PATH"

# ---------- ZIM ----------
# Let Zim initialize completion instead of Ubuntu's global zshrc.
skip_global_compinit=1
export ZIM_HOME="$XDG_CACHE_HOME/zim"
export ZIM_CONFIG_FILE="$ZDOTDIR/zimrc"
