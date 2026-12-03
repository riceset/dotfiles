<h1 align="center">
	dotfiles
</h1>

<p align="center">
	<b><i>My dotfiles.</i></b><br>
</p>

## Setup on a new Mac

### 1. Homebrew

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 2. CLI tools and apps

```sh
brew install stow git git-lfs gh mise neovim tmux \
  eza bat fd ripgrep fzf zoxide yazi btop git-delta jq
brew install --cask ghostty font-jetbrains-mono-nerd-font
```

| Tool | Replaces |
| --- | --- |
| [eza](https://github.com/eza-community/eza) | `ls` / lsd |
| [bat](https://github.com/sharkdp/bat) | `cat` |
| [fd](https://github.com/sharkdp/fd) | `find` |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | `grep` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | `cd` / z |
| [yazi](https://github.com/sxyazi/yazi) | ranger |
| [btop](https://github.com/aristocratos/btop) | htop |
| [delta](https://github.com/dandavison/delta) | git's diff pager |
| [Ghostty](https://ghostty.org) | kitty / iTerm2 |

### 3. Dotfiles

```sh
git clone https://github.com/riceset/dotfiles ~/dotfiles
cd ~/dotfiles/packages
stow -vRt ~ *
```

### 4. Languages (mise)

Languages are managed with [mise](https://mise.jdx.dev), not Homebrew.
Global versions live in `~/.config/mise/config.toml`.

```sh
mise install            # installs node, python, go, rust from the global config
mise use -g node@22     # change a global version
mise use python@3.12    # pin a version for the current project (writes mise.toml)
```

### 5. Containers (Kiri)

[Kiri](https://github.com/libracoder/kiri) replaces Docker Desktop. It bundles the
`docker` CLI, Compose and buildx, and runs containers in a small Linux VM.

```sh
brew install --cask libracoder/kiri/kiri
/Applications/Kiri.app/Contents/MacOS/kiri setup --use --no-profiles
docker run --rm alpine echo hello   # check it works
```

`--no-profiles` stops `kiri setup` from writing to the shell config;
`exports.zsh` already puts `~/.kiri/bin` (`docker`, `kiri`) on `PATH`.
Use the cask, not the `libracoder/kiri/kiri` formula: the formula fails to
install on 0.3.0 (`Errno::ENOENT: Kiri.app`).

### 6. Claude Code

Installed with its native installer (auto-updates, not via Homebrew):

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

## Packages

| Package | Config |
| --- | --- |
| `zsh` | `~/.zshenv`, `~/.config/zsh/` |
| `nvim` | `~/.config/nvim/` |
| `tmux` | `~/.config/tmux/` |
| `git` | `~/.gitconfig` |
| `gh` | `~/.config/gh/config.yml` |
| `ghostty` | `~/.config/ghostty/config` |
| `yazi` | `~/.config/yazi/` |
| `mise` | `~/.config/mise/config.toml` |

<a href="https://github.com/riceset/"><img align='right' src='https://user-images.githubusercontent.com/48802655/110702518-5fc7a700-81d1-11eb-9bff-35a31eb4f6d0.gif' width='60'></a>
