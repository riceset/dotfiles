# Window title
#   Ghostty and tmux: just the dir, updated before each prompt. The dir is kept short:
#     in a git repo it starts at the repo name: repo, repo/a/b, repo/…/b/c
#     elsewhere it is the last 3 folders:       ~/a/b, …/b/c/d
#   other terminals: left blank
if [[ "$TERM_PROGRAM" == (ghostty|tmux) ]]; then
  _title_user_host_dir() {
    local dir repo
    local -a info parts
    info=("${(@f)$(git rev-parse --show-toplevel --show-prefix 2>/dev/null)}")
    if [[ -n "${info[1]}" ]]; then
      repo=${info[1]:t}
      parts=(${(s:/:)info[2]})
      if (( ${#parts} > 2 )); then
        dir="$repo/…/${(j:/:)parts[-2,-1]}"
      else
        dir="$repo${parts:+/${(j:/:)parts}}"
      fi
    else
      dir=$(print -P '%(4~|…/%3~|%~)')
    fi
    print -n "\e]0;${dir}\a"
  }
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _title_user_host_dir
else
  echo -ne "\033]0;\007"
fi

# Prompt: Starship (~/.config/starship.toml), or a plain "$ " without it.
# Ghostty and tmux (title bar) and the Claude app terminal leave the folder out: just "$".
[[ "$TERM_PROGRAM" == (ghostty|tmux|claude-desktop) ]] && export STARSHIP_CONFIG="$HOME/.config/starship-ghostty.toml"
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
else
  PS1="$ "
fi
