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
brew install chezmoi git git-lfs gh mise neovim tree-sitter-cli tmux \
  eza bat fd ripgrep fzf zoxide yazi btop git-delta jq atuin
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

🎨 Same colors as the terminal, One Dark Darker:

```sh
claude plugin marketplace add navarasu/onedark.nvim
claude plugin install onedark-classic@navarasu
```

Then pick **One Dark Classic - Darker** in `/theme`, or **Darker Light** for light mode: it doesn't
switch by itself. `exports.zsh` sets `CLAUDE_CODE_TMUX_TRUECOLOR=1` so tmux shows the exact colors.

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
- 🧩 **Nerd Font icons** built in (eza, Neovim)

```sh
brew install --cask font-maple-mono-nf
```

Ghostty picks it up from `~/.config/ghostty/config` (`font-family = "Maple Mono NF"`).

🙈 The Claude desktop app's terminal has a fixed font and can't draw Nerd icons, so there
`NO_NERD_FONT=1` is set (see `exports.zsh`) and eza, yazi and Neovim switch to plain text.

## 👻 Ghostty

[Ghostty](https://ghostty.org) is my terminal. Its config lives in `~/.config/ghostty/config`:

- 🌗 **One Dark Darker, light and dark**: follows macOS. See [Colors](#-colors)
- 🔤 **Maple Mono NF** at 13 pt with ligatures
- 🪟 **Clean window**: a transparent, draggable title bar with the window buttons, no folder icon,
  and roomy padding
- 🧘 **Quiet**: no window title, and the prompt is [just `❯`](#-prompt)
- 📋 **Copy on select**, faster mouse scrolling, no "close this window?" prompt

Ghostty reloads the config with `Cmd-Shift-,`.

🎨 A custom app icon (Ghostty Light, macOS 27 style) is in `~/.config/ghostty/Ghostty.icns`.
To use it, uncomment `macos-icon = custom` in the config.

## 🎨 Colors

One palette for everything: [One Dark Darker](https://github.com/navarasu/onedark.nvim) and its light
version, on a neutral background (`#181818` in dark mode, white in light). It lives only in Ghostty's
themes, `riceset-dark` and `riceset-light` in `~/.config/ghostty/themes/`. The prompt, tmux and Neovim use
the terminal's colors, so they change with it, and all of them follow macOS light/dark.

| Color | Dark | Light | In code |
| --- | --- | --- | --- |
| 🟣 Purple | `#bf68d9` | `#9c189a` | keywords: `return` `@interface` `#import`, and operators |
| 🔵 Blue | `#4fa6ed` | `#2b65e7` | functions and methods |
| 🟢 Green | `#8ebd6b` | `#3a7c39` | strings |
| 🟡 Yellow | `#e2b86b` | `#8f5f00` | classes and types |
| 🟠 Orange | `#cc9057` | `#b34f00` | numbers, constants, `int` `void` `BOOL`, Swift enum cases |
| 🔴 Red | `#e55561` | `#cc3529` | variables, and in italics `self` `this` and parameters |
| 🩵 Cyan | `#48b0bd` | `#0075aa` | properties, fields and Swift argument labels |

To change one, edit it in the theme, then `chezmoi apply` and `Cmd-Shift-,` in Ghostty:

```sh
chezmoi edit --apply ~/.config/ghostty/themes/riceset-dark
```

## ❯ Prompt

```text
❯ echo hello
hello
❯
```

Green, or red if the last command failed. No folder, no git: `pwd` and `git status` when I need them.
It is plain zsh, in `~/.config/zsh/prompt.zsh`. Other terminals get a `$`.

## 🪟 tmux

[tmux](https://github.com/tmux/tmux) runs inside Ghostty and keeps sessions alive. Its config is
`~/.config/tmux/tmux.conf`.

- 🎨 **Same colors as Ghostty**: tmux uses the terminal's own colors, so it follows light/dark too.
  The status bar has no background: the session name in blue, then the windows (`1 nvim  2 zsh`)
- ➖ **Plain grey line** between panes, the same around the active one
- 📋 **Copying reaches the macOS clipboard**, from the mouse or vi copy mode
- ⚡ **Neovim-friendly**: no Esc delay, true color, and files reload when you come back to them
- 📂 New windows and splits open in the **current folder**; windows and panes count from **1**

The prefix is the default `Ctrl-b`: press it, let go, then press the key. For example, an editor with a
shell under it:

```text
nvim main.m      open the editor
Ctrl-b  -        split top and bottom
make             build in the new pane
Ctrl-b  k        back up to the editor
```

| Keys | Does |
| --- | --- |
| `prefix` `\|` / `-` | Split side by side / top and bottom |
| `prefix` `h` `j` `k` `l` | Move between panes |
| `prefix` `H` `J` `K` `L` | Resize the pane (hold to repeat) |
| `prefix` `c` | New window |
| `prefix` `x` / `&` | Close the pane / window, without asking |
| `prefix` `[` then `v`, `y` | Copy mode: select, copy (`Ctrl-v` for a block) |
| `prefix` `r` | Reload the config |

## 📝 Neovim

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/nvim-code-dark.png">
  <img src="assets/nvim-code-light.png" width="620" alt="An Objective-C class and a Makefile in Neovim">
</picture>

### 🌳 Syntax highlighting

From [Tree-sitter](https://github.com/nvim-treesitter/nvim-treesitter), on its `main` branch. It needs
Neovim 0.12 and `tree-sitter-cli`, both in the `brew install` above.

- 📦 The languages I use (C, C++, Objective-C, Swift, web, Python, Ruby, Go, Rust…) install on the first
  start. **Any other installs itself** the first time you open a file of it
- ✍️ **Italics** like in VS Code: comments, keywords, `self`/`this` and parameters
- 🌈 **No plain words**: variables and operators have a color too
- 🐦 **Swift** has extra rules for types, enum cases, closure parameters and `@State`
- 🛠️ **Makefiles** are more colorful than usual: flags, values, files, `$(…)` and `$@` each get a color
- 🍎 `.m` files, and `.h` files next to one, open as **Objective-C** even when they are empty

| I want to… | Do |
| --- | --- |
| Add a language | add it to the list in `lua/plugins/configs/treesitter.lua` |
| Change a color or an italic | edit `lua/highlights.lua` |
| Color something that has no color | add a rule to `after/queries/<language>/highlights.scm` |
| Update the parsers | `:TSUpdate` |
| Find out why colors are missing | `:checkhealth nvim-treesitter` |

### 📐 Indentation

A tab is **4 spaces**. Go and Makefiles keep real tabs; Ruby, YAML and Terraform keep 2 spaces. `gg=G`
indents the whole file again.

It is Neovim's own indentation, plus rules for what it gets wrong. `@private` stays at the margin, like
`private:` in C++, and what follows goes one level in:

```objc
@interface Player : NSObject {
@private
    int hp;
}

@end
```

### 🔬 Binary files

Opening a program shows what is in it instead of `^@^@^@`: its libraries, its symbols and its
**assembly**, with C++ names spelled out (`Player::damage(int)`). Any other binary file shows a hex dump.

```sh
clang -framework Foundation main.m -o player
nvim player
```

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/nvim-binary-dark.png">
  <img src="assets/nvim-binary-light.png" width="620" alt="A program opened in Neovim: libraries, symbols and assembly">
</picture>

The view is read-only, so saving can't break the program. `:e ++bin` shows the raw bytes and
`:e ++nobin` comes back.

### ⌨️ Keys

The leader is `Space`.

| Keys | Does |
| --- | --- |
| `Space` `f` `f` / `Space` `f` `g` | Find a file / search text in all files |
| `Ctrl-n` / `Ctrl-h` | Open or close the file tree / go to it |
| `Space` `/` | Comment the line or the selection |
| `Space` `f` `m` | Format the file |
| `Ctrl-s` | Save |
| `Ctrl-c` | Copy the whole file |
| `Ctrl-q` | Close the file |
| `j` `k`, typed fast | Leave insert mode |

### 🗺️ Where things are

Under `~/.config/nvim/`:

| File | What |
| --- | --- |
| `lua/options.lua` | Tabs, file types and general options |
| `lua/mappings.lua` | Keys |
| `lua/highlights.lua` | Which color each piece of code gets, and italics |
| `lua/plugins/` | Plugins and their setup |
| `lua/objc_indent.lua`, `after/indent/` | Indentation for Objective-C and Swift |
| `lua/binary.lua`, `syntax/disasm.vim` | The view for binary files |
| `after/queries/` | Extra colors for Swift, shell, SQL, CSS, Dockerfiles and Makefiles |
| `after/syntax/make.vim` | Colors inside the values of a Makefile |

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
| 🐢 Atuin | `~/.config/atuin/config.toml` |
| 📝 Neovim | `~/.config/nvim/` |
| 🪟 tmux | `~/.config/tmux/` |
| 🌿 git | `~/.gitconfig` |
| 🐙 gh | `~/.config/gh/config.yml` |
| 👻 Ghostty | `~/.config/ghostty/config`, light and dark themes in `themes/` |
| 🗂️ yazi | `~/.config/yazi/` |
| 🧪 mise | `~/.config/mise/config.toml` |

<a href="https://github.com/riceset/"><img align='right' src='https://user-images.githubusercontent.com/48802655/110702518-5fc7a700-81d1-11eb-9bff-35a31eb4f6d0.gif' width='60'></a>
