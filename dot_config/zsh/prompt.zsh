# Prompt: just "❯" in Ghostty and tmux, "$" in other terminals. Red if the last command failed.
if [[ -z "$NO_NERD_FONT" && "$TERM_PROGRAM" == (ghostty|tmux) ]]; then
  PROMPT='%(?.%F{green}.%F{red})❯%f '
else
  PROMPT='%(?..%F{red})$%f '
  echo -ne "\033]0;\007"   # blank window title
fi
