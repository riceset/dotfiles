# Window title
#   Ghostty: "user@host: dir", updated before each prompt. The dir is kept short:
#     in a git repo it starts at the repo name: repo, repo/a/b, repo/…/b/c
#     elsewhere it is the last 3 folders:       ~/a/b, …/b/c/d
#   other terminals (Terminal.app): left blank
if [[ "$TERM_PROGRAM" == ghostty ]]; then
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
    print -n "\e]0;${USER}@${HOST%%.*}: ${dir}\a"
  }
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _title_user_host_dir
else
  echo -ne "\033]0;\007"
fi

# Prompt: Starship (~/.config/starship.toml), or a plain "$ " without it.
# Ghostty shows the folder in its title bar, so its prompt leaves it out.
[[ "$TERM_PROGRAM" == ghostty ]] && export STARSHIP_CONFIG="$HOME/.config/starship-ghostty.toml"
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
else
  PS1="$ "
fi
