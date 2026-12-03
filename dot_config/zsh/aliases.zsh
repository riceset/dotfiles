alias vi=nvim

# Modern replacements
# Nerd Font icons, unless the terminal can't draw them (see exports.zsh)
if [[ -n "$NO_NERD_FONT" ]]; then _icons=never; else _icons=auto; fi
alias ls="eza --icons=$_icons"
alias ll="eza -l --icons=$_icons --git"
alias la="eza -la --icons=$_icons --git"
alias tree="eza --tree --icons=$_icons"
unset _icons
alias cat='bat --paging=never'
alias top='btop'

# Useful
alias mv='mv -iv'
alias cp='cp -riv'
alias rm='rm -v'

# Paths
alias garden="cd $HOME/Library/Mobile\ Documents/com~apple~CloudDocs/Garden"
