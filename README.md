<h1 align="center">
	dotfiles
</h1>

<p align="center">
	<b><i>My dotfiles, managed with <a href="https://www.chezmoi.io">chezmoi</a>.</i></b><br>
</p>

## 🧭 How it works

This repo holds the "source" copy of my config. `chezmoi apply` copies it into my home folder.

```mermaid
flowchart LR
    GH["☁️ GitHub<br/>riceset/dotfiles"] -- "chezmoi init / update" --> SRC["📁 ~/.local/share/chezmoi<br/>(this repo)"]
    SRC -- "chezmoi apply" --> HOME["🏠 ~/.zshenv<br/>~/.gitconfig<br/>~/.config/…"]
    HOME -- "chezmoi re-add" --> SRC
    SRC -- "git push" --> GH
```

File names in the repo use chezmoi's naming: `dot_` becomes a leading `.`.

| In this repo | On disk |
| --- | --- |
| `dot_zshenv` | `~/.zshenv` |
| `dot_gitconfig` | `~/.gitconfig` |
| `dot_config/zsh/dot_zshrc` | `~/.config/zsh/.zshrc` |

## 🚀 Setup on a new Mac

**1. 🍺 Homebrew**

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**2. 📦 Tools and apps**

```sh
brew install chezmoi git git-lfs gh mise neovim tmux \
  eza bat fd ripgrep fzf zoxide yazi btop git-delta jq atuin starship
brew install --cask ghostty font-maple-mono-nf
```

**3. 🏠 Dotfiles**

```sh
chezmoi init --apply riceset
```

That clones this repo to `~/.local/share/chezmoi` and writes every config file.

**4. 🧪 Languages (mise)**

```sh
mise install            # node, python, go, rust from ~/.config/mise/config.toml
```

**5. 🐳 Containers (Kiri)**

[Kiri](https://github.com/libracoder/kiri) replaces Docker Desktop. It brings the `docker` CLI, Compose and buildx.

```sh
brew install --cask libracoder/kiri/kiri
/Applications/Kiri.app/Contents/MacOS/kiri setup --use --no-profiles
docker run --rm alpine echo hello   # ✅ check it works
```

🙈 Skip the `~/Kiri` folder (a read-only Finder view of container files):

```sh
P=~/Library/LaunchAgents/dev.kiri.daemon.plist
/usr/libexec/PlistBuddy -c 'Add :EnvironmentVariables dict' -c 'Add :EnvironmentVariables:KIRI_NO_FINDER string 1' $P
launchctl bootout gui/$(id -u)/dev.kiri.daemon; launchctl bootstrap gui/$(id -u) $P
rmdir ~/Kiri
```

> [!NOTE]
> Use the cask, not the `libracoder/kiri/kiri` formula: the formula fails to install on 0.3.0.
> `--no-profiles` keeps Kiri out of the zsh config; `exports.zsh` already puts `~/.kiri/bin` on `PATH`.

**6. 📱 Xcode (iOS simulators)**

Installed with [xcodes](https://github.com/XcodesOrg/xcodes): the normal (stable) release, not a beta. It asks for your Apple ID.

```sh
brew install xcodesorg/made/xcodes aria2
xcodes install --latest --experimental-unxip --select --empty-trash
xcodebuild -downloadPlatform iOS   # the iOS simulator runtime (~8 GB)
open -a Simulator        # ✅ check it works
```

Then keep one simulator and slim it: see [iOS development](#-ios-development).

**7. 🤖 Claude Code**

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

## 📱 iOS development

### 🪶 One slim simulator

I keep a single simulator, the **iPhone 17**. Xcode makes one for every device, so delete the rest:

```sh
xcrun simctl list devices                # find the UDIDs
xcrun simctl delete <udid>               # repeat for each one you don't need
```

Add another device any time in Xcode: **Window → Devices and Simulators**.

[simslim](https://github.com/MobAI-App/simslim) turns off ~170 background services a simulator
doesn't need, so it uses far less memory (about 4 GB → 1 GB in simslim's own test).

```sh
brew install mobai-app/tap/simslim
simslim list                             # the simulator's UDID
simslim on <udid> --preserve-boot-state  # slim it; `simslim off <udid>` undoes it
```

### 🧹 Free disk space

Simulators pile up caches and logs. See what can go, then clean it:

```sh
simslim disk-plan <udid>
simslim disk-clean <udid> --categories caches,logs,temporary --confirm
```

> [!NOTE]
> simslim needs an iOS 18 or newer simulator runtime. `disk-clean` deletes for good, but only
> generated files: installed apps, app data and documents stay.

## 🔤 Font

I use **[Maple Mono NF](https://font.subf.dev)** everywhere: a rounded coding font with

- 🔗 **ligatures**: `=>` `->` `!=` `===` `<=` turn into single symbols
- ✍️ **cursive italics** for comments and italic text
- 🧩 **Nerd Font icons** built in (eza, Starship, Neovim)

```sh
brew install --cask font-maple-mono-nf
```

Ghostty picks it up from `~/.config/ghostty/config` (`font-family = "Maple Mono NF"`).

🙈 The Claude desktop app's terminal has a fixed font and can't draw Nerd icons, so there
`NO_NERD_FONT=1` is set (see `exports.zsh`) and eza, yazi and Neovim switch to plain text.

## 👻 Ghostty

[Ghostty](https://ghostty.org) is my terminal. Its config lives in `~/.config/ghostty/config`:

- 🌗 **Colors follow macOS light/dark**: `riceset-dark` (warm dark grey `#2b2a26`) and
  `riceset-light`, both in `~/.config/ghostty/themes/`
- 🔤 **Maple Mono NF** at 13 pt with ligatures
- 🪟 **Clean window**: a transparent, draggable title bar with the window buttons, no folder icon,
  and roomy padding
- 🏷️ **Title** is just the current folder, set by `prompt.zsh` (Ghostty's own title is off), so the
  prompt itself is only `$` (`starship-ghostty.toml`)
- 📋 **Copy on select**, faster mouse scrolling, no "close this window?" prompt

Ghostty reloads the config with `Cmd-Shift-,`.

🎨 A custom app icon (Ghostty Light, macOS 27 style) is in `~/.config/ghostty/Ghostty.icns`.
To use it, uncomment `macos-icon = custom` in the config.

## 🪟 tmux

[tmux](https://github.com/tmux/tmux) runs inside Ghostty and keeps sessions alive. Its config is
`~/.config/tmux/tmux.conf`.

- 🎨 **Same colors as Ghostty**: tmux uses the terminal's own colors, so it follows light/dark too.
  The status bar has no background: the session name in blue, then the windows (`1 nvim  2 zsh`)
- 🏷️ **Same title**: Ghostty's window shows the active pane's folder (set by `prompt.zsh`), and the
  prompt stays a bare `$`
- 📋 **Copying reaches the macOS clipboard**, from the mouse or vi copy mode
- ⚡ **Neovim-friendly**: no Esc delay, true color, and files reload when you come back to them
- 📂 New windows and splits open in the **current folder**; windows and panes count from **1**

The prefix is the default `Ctrl-b`.

| Keys | Does |
| --- | --- |
| `prefix` `\|` / `-` | Split side by side / top and bottom |
| `prefix` `h` `j` `k` `l` | Move between panes |
| `prefix` `H` `J` `K` `L` | Resize the pane (hold to repeat) |
| `prefix` `c` | New window |
| `prefix` `x` / `&` | Close the pane / window, without asking |
| `prefix` `[` then `v`, `y` | Copy mode: select, copy (`Ctrl-v` for a block) |
| `prefix` `r` | Reload the config |

## ✏️ Everyday use

| I want to… | Run |
| --- | --- |
| Edit a config file | `chezmoi edit ~/.config/zsh/aliases.zsh` |
| See what would change | `chezmoi diff` |
| Write the repo's files to my home | `chezmoi apply` |
| Save a file an app changed (e.g. `lazy-lock.json`) | `chezmoi re-add` |
| Open the repo to commit and push | `chezmoi cd` |
| Pull my latest config on another Mac | `chezmoi update` |

## 🧰 Tools

| Tool | Replaces | Why |
| --- | --- | --- |
| 🔎 [ripgrep](https://github.com/BurntSushi/ripgrep) | `grep` | Very fast code search |
| 📂 [fd](https://github.com/sharkdp/fd) | `find` | Simpler file search |
| 🚀 [zoxide](https://github.com/ajeetdsouza/zoxide) | `cd` | `z <dir>` jumps to folders you use often |
| 🔮 [fzf](https://github.com/junegunn/fzf) | — | Fuzzy finder: `Ctrl-T` files, `Alt-C` folders |
| 🦇 [bat](https://github.com/sharkdp/bat) | `cat` | Syntax highlighting |
| 📋 [eza](https://github.com/eza-community/eza) | `ls` | Icons and git status in listings |
| 🎨 [delta](https://github.com/dandavison/delta) | git's diff pager | Easier-to-read diffs |
| 🧩 [jq](https://github.com/jqlang/jq) | — | Work with JSON |
| 📊 [btop](https://github.com/aristocratos/btop) | `top` | Resource monitor |
| 🐢 [Atuin](https://github.com/atuinsh/atuin) | shell history | Search history with `Ctrl-R` (stays local) |
| ⭐ [Starship](https://starship.rs) | shell prompt | Minimal prompt: folder, git branch, `$` |
| 🗂️ [yazi](https://github.com/sxyazi/yazi) | ranger | Terminal file manager (`y`) |
| 🪟 [tmux](https://github.com/tmux/tmux) | — | Splits, windows and sessions that stay alive |
| 👻 [Ghostty](https://ghostty.org) | iTerm2 | Terminal app |
| 🔤 [Maple Mono NF](https://font.subf.dev) | — | Font with ligatures, cursive italics and Nerd icons |
| 🐳 [Kiri](https://github.com/libracoder/kiri) | Docker Desktop | Small, fast containers |
| 🧪 [mise](https://mise.jdx.dev) | nvm, pyenv… | One tool for language versions |
| 📱 [xcodes](https://github.com/XcodesOrg/xcodes) | App Store | Install and switch Xcode versions |
| 🪶 [simslim](https://github.com/MobAI-App/simslim) | — | Lighter iOS simulators: less memory, cache cleanup |

## 🗃️ What's in here

| Config | Lives at |
| --- | --- |
| 🐚 zsh | `~/.zshenv`, `~/.config/zsh/` |
| ⭐ Starship | `~/.config/starship.toml` (`starship-ghostty.toml` in Ghostty) |
| 🐢 Atuin | `~/.config/atuin/config.toml` |
| 📝 Neovim | `~/.config/nvim/` |
| 🪟 tmux | `~/.config/tmux/` |
| 🌿 git | `~/.gitconfig` |
| 🐙 gh | `~/.config/gh/config.yml` |
| 👻 Ghostty | `~/.config/ghostty/config`, light and dark themes in `themes/` |
| 🗂️ yazi | `~/.config/yazi/` |
| 🧪 mise | `~/.config/mise/config.toml` |

<a href="https://github.com/riceset/"><img align='right' src='https://user-images.githubusercontent.com/48802655/110702518-5fc7a700-81d1-11eb-9bff-35a31eb4f6d0.gif' width='60'></a>
