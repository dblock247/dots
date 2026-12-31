# Dotfiles

Shared Zsh, Starship, Neovim, and Zed configuration for macOS and Linux.

## Setup on macOS or Linux

Install GNU Stow, Zsh, Git, `curl`, and Starship 1.28 or newer. With this repo
checked out at `~/.dots`, preview the links before installing:

```sh
cd "$HOME/.dots"
stow --simulate --verbose --no-folding --target="$HOME" .
```

Resolve any conflicts with existing configs first, then run the Stow command
without `--simulate`. Keep `--no-folding` so local state stays beside individual
links rather than being written through a directory link into the checkout.

### Convert an existing Stow directory link

Check `ls -ld ~/.config ~/.config/zsh` for links into `~/.dots`. A normal
`--no-folding` install does not convert an existing Stow directory link.
Back up any local files you need, then preview the conversion from `~/.dots`:

```sh
stow --simulate --verbose --restow --no-folding --target="$HOME" .
```

If the preview looks right, run it without `--simulate`. Ignored files already
inside the checkout stay there; Stow does not move them to the new real
directory. Old links to files no longer installed, such as `~/.stowrc`, may
remain. If you clean them up, remove only symlinks in your home that point into
this checkout, not regular files or the links’ destinations.

## Zsh and Starship

Start a new Zsh session with `exec zsh -l`. Zim installs its plugins on first
launch, which needs network access. Starship reads
[`~/.config/starship/starship.toml`](.config/starship/starship.toml). Select a
[Nerd Font](https://www.nerdfonts.com/font-downloads) in your terminal if you
want the prompt icons to render. Run `starship prompt` in Zsh to check it.

The Stow command above installs into `~/.config`. If you use a custom
`XDG_CONFIG_HOME`, set it before starting Zsh and install the `zsh` and
`starship` config directories under that path instead. An explicit `ZDOTDIR`
or `STARSHIP_CONFIG` takes precedence.

Put machine-specific shortcuts in `~/.aliases.local`. Zsh loads this file
last if it exists. Create it on each machine; it does not need to be linked by Stow.

New Zsh sessions save history to `$XDG_STATE_HOME/zsh/history` (normally
`~/.local/state/zsh/history`) unless you already set `HISTFILE`. Existing
`.zhistory` and `.zsh_history` files are left untouched.

## Neovim

The shared config lives in [`.config/nvim`](.config/nvim). Install it at
`~/.config/nvim` on macOS and Linux (or `$XDG_CONFIG_HOME/nvim` if you set
`XDG_CONFIG_HOME`). Use Neovim 0.12 or newer for its built-in `vim.pack`
plugin manager. The first launch needs network access to install plugins at
versions recorded in `nvim-pack-lock.json`. See the
[Neovim config README](.config/nvim/README.md#install-external-dependencies)
for tool and build dependencies, then run `:checkhealth` in Neovim.
