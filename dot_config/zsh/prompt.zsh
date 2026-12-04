# Window title
#   Ghostty: "user@host: dir", updated before each prompt
#   other terminals (Terminal.app): left blank
if [[ "$TERM_PROGRAM" == ghostty ]]; then
  _title_user_host_dir() { print -Pn "\e]0;%n@%m: %~\a" }
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _title_user_host_dir
else
  echo -ne "\033]0;\007"
fi

# Prompt: Starship (~/.config/starship.toml), or a plain "$ " without it
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
else
  PS1="$ "
fi
