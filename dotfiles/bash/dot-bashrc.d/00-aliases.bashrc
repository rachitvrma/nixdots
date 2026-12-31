# vim: set ft=bash:
if have eza; then
  alias ls='eza --group-directories-first --icons=auto'
  alias l='ls -l'
  alias ll='ls -l --header --git'
  alias la='ls -a'
  alias lla='ls -al --header --git'
  alias lt='ls --tree --level=2 --git-ignore'
else
  alias l='ls -l'
  alias ll='ls -lh'
  alias la='ls -a'
  alias lla='ls -lah'
fi

alias l='ls -l'
alias ll='ls -l'
alias la='ls -a'
alias lla='ls -al'

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

alias ..='cd ..'
alias ...='cd ../..'
alias vim='emacsclient -c'
alias ex='emacsclient -c'
alias vi='emacsclient -c'
alias nano='emacsclient -c'
[[ -x /run/current-system/sw/bin/vim ]] && alias ovim='/run/current-system/sw/bin/vim'

if have bat; then
  alias cat='bat --paging=never'
fi

if have fastfetch; then
  alias ff='fastfetch'
fi

if have sl; then
  alias sl='sl -dFGl'
fi

if have btop; then
  alias btop='btop --force-utf'
fi
