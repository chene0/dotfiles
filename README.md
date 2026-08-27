# Dotfiles

Personal configuration managed with [GNU Stow](https://www.gnu.org/software/stow/).
Each top-level package mirrors the paths it owns under `$HOME`.

## Packages

- `shell`: Zsh and Bash startup files
- `git`: Git configuration and global ignore rules
- `tmux`: tmux configuration
- `nvim`: Neovim configuration
- `kitty`: Kitty configuration and theme
- `btop`: btop configuration
- `zathura`: Zathura configuration
- `herdr`: Herdr's durable `config.toml`

Hyprland and Waybar are intentionally not managed here. Herdr logs, sockets,
session state, release notes, and plugin locks are generated at runtime and are
also excluded.

## Install

Install GNU Stow, clone this repository, then run a simulation first:

```sh
cd /path/to/dotfiles
stow --simulate --verbose --target="$HOME" shell git tmux nvim kitty btop zathura herdr
```

If the simulation reports no unexpected conflicts, create the links:

```sh
stow --verbose --target="$HOME" shell git tmux nvim kitty btop zathura herdr
```

Back up or move existing target files before running Stow. Do not use
`stow --adopt` unless you intend existing files to replace the repository's
versions.

## Local configuration

Put machine-specific paths, environment variables, and secrets in
`~/.zshrc.local`. The tracked `.zshrc` loads it when present, while `*.local`
is ignored by Git.

For this machine, the removed course-specific path can be kept locally with:

```zsh
export PATH="$HOME/dev/academic/ece_208/ece208/bin:$PATH"
```
