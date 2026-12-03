# Window title: left empty on purpose
echo -ne "\033]0;\007"

# Prompt: Starship (~/.config/starship.toml), or a plain "$ " without it
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
else
  PS1="$ "
fi
