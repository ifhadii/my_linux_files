autoload -U colors && colors

# User@Host (Oh-My-Zsh safe style)
PROMPT_USER_HOST='%F{green}%n%f%F{green}@%F{green}%m%f'

# Short path (LAST 2 folders only, OMZ safe)
function omz_short_path() {
  local p="${PWD/#$HOME/~}"
  local arr=(${(s:/:)p})

  if (( ${#arr} <= 3 )); then
    echo "$p"
  else
    echo "~/${arr[-2]}/${arr[-1]}"
  fi
}

# Build prompt
setopt PROMPT_SUBST

PROMPT='%B[%B${PROMPT_USER_HOST}%f:%F{white}$(omz_short_path)%f%b%B]%b$ '

RPROMPT='%F{red}%(?..%? )%f'
