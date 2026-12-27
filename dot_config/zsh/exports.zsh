# Language
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# PATH (~/.local/bin is where Claude Code's native installer puts `claude`)
export PATH="$HOME/.local/bin:$PATH"

# Kiri (Docker replacement): its docker, compose and kiri CLIs
export PATH="$HOME/.kiri/bin:$PATH"

# Nerd Font icons: the Claude desktop app's terminal can't draw them, so
# eza, yazi and Neovim switch to plain text when NO_NERD_FONT is set
if [[ "$TERM_PROGRAM" == claude-desktop ]]; then
  export NO_NERD_FONT=1
  export YAZI_CONFIG_HOME="$HOME/.config/yazi-plain"
fi

# eza: two spaces after icons (Nerd icons are drawn wide and cover a single space)
export EZA_ICON_SPACING=2

# Claude Code: exact theme colors inside tmux (it uses only 256 there by default)
export CLAUDE_CODE_TMUX_TRUECOLOR=1

# Editor
export VISUAL=nvim
export EDITOR=nvim
