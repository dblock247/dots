# Interactive Zsh configuration.

export STARSHIP_CONFIG="${STARSHIP_CONFIG:-${XDG_CONFIG_HOME:-$HOME/.config}/starship/starship.toml}"

export MANPATH="/usr/local/man:$MANPATH"
export PATH=${HOME}/bin:$PATH
export PATH=$PATH:$HOME/.dotnet/tools
export PATH=$PATH:$HOME/.docker/bin

# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end

# Docker completions
if [[ -d "$HOME/.docker/completions" ]]; then
  fpath=("$HOME/.docker/completions" "${fpath[@]}")
fi

# Keep shell history outside the Stow checkout, before Zim sets its default.
if (( ! ${+HISTFILE} )); then
  HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
  (umask 077; mkdir -p -- "${HISTFILE:h}") || HISTFILE=''
fi

# Zim setup
if [[ -n ${ZIM_HOME:-} ]]; then
  export ZSH_CACHE_DIR="$ZIM_HOME/oh-my-zsh"
  mkdir -p "$ZSH_CACHE_DIR/completions"
  fpath=("$ZSH_CACHE_DIR/completions" "${fpath[@]}")

  # Don't leave a partial download where the next shell would source it.
  if [[ ! -s "$ZIM_HOME/zimfw.zsh" ]] && _zim_download=$(mktemp "$ZIM_HOME/zimfw.zsh.XXXXXX"); then
    if curl -fsSL -o "$_zim_download" \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh && [[ -s $_zim_download ]]; then
      mv -f -- "$_zim_download" "$ZIM_HOME/zimfw.zsh"
    fi
    rm -f -- "$_zim_download"
    unset _zim_download
  fi

  if [[ -s "$ZIM_HOME/zimfw.zsh" ]] &&
      { [[ "$ZIM_HOME/init.zsh" -nt "${ZIM_CONFIG_FILE:-${ZDOTDIR:-$HOME}/.zimrc}" ]] ||
        source "$ZIM_HOME/zimfw.zsh" init; } &&
      [[ -s "$ZIM_HOME/init.zsh" ]]; then
    zstyle ':zim:git' aliases-prefix 'g'
    source "$ZIM_HOME/init.zsh" ||
      print -u2 -- 'Zim initialization failed; some modules may not have loaded.'
  else
    print -u2 -- 'Zim setup failed; continuing without Zim.'
  fi
fi

# Personal aliases
source "${ZDOTDIR:-${XDG_CONFIG_HOME:-$HOME/.config}/zsh}/.aliases"

# Initialize Starship if installed
ZLE_RPROMPT_INDENT=0
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
