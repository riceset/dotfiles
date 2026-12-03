# Window title
echo -ne "\033]0;$USER@$(hostname -s)\007"

# Prompt: Starship (~/.config/starship.toml), or a plain "$ " without it
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
else
  PS1="$ "
fi
