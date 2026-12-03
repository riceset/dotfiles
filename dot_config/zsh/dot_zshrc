#            _
#    _______| |__  _ __ ___
#   |_  / __| '_ \| '__/ __|
#  _ / /\__ \ | | | | | (__
# (_)___|___/_| |_|_|  \___|

source "$ZDOTDIR/functions.zsh"

add_plugin "zsh-users/zsh-syntax-highlighting"

add_file "exports.zsh"
add_file "aliases.zsh"
add_file "prompt.zsh"
add_file "tabcomp.zsh"

# Language versions (node, python, go, rust, ...)
command -v mise >/dev/null && eval "$(mise activate zsh)"

# Smarter cd (`z <dir>`)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Local secrets, not tracked in git
[ -f "$HOME/.secrets_env" ] && source "$HOME/.secrets_env"
