# vim: set ft=bash:
# Tool initialisation. Loaded last on purpose: starship, direnv and zoxide all
# hook PROMPT_COMMAND, and zoxide should come after the others.

# Let's make it look good
if have fastfetch; then
  fastfetch
fi

# Television: shell integration (key bindings)
if have tv; then
  eval "$(tv init bash)"
fi

# Carapace: multi-shell completions
if have carapace; then
  source <(carapace _carapace bash)
fi

# pay-respects: fix the previous command
if have pay-respects; then
  eval "$(pay-respects bash --alias)"
fi

# fzf: Source the noctalia's fzf template
if have fzf; then
  [ -f ~/.config/fzf/themes/noctalia.sh ] && source ~/.config/fzf/themes/noctalia.sh
fi

# Starship prompt
if have starship; then
  eval "$(starship init bash)"
fi

# Direnv
if have direnv; then
  eval "$(direnv hook bash)"
fi

# Nix Devenv initialization
if have devenv; then
  eval "$(devenv hook bash)"
fi

if have vivid; then
  # shellcheck disable=SC2155
  export LS_COLORS="$(vivid generate gruvbox-dark-hard)"
fi

# Zoxide (keep last)
if have zoxide; then
  # Zoxide uses it's own fzf defaults
  export _ZO_FZF_OPTS="$FZF_DEFAULT_OPTS \
  --height=45% \
  --layout=reverse \
  --border=rounded \
  --border-label=' zoxide ' \
  --border-label-pos=3 \
  --prompt='⟫ ' \
  --pointer='▌' \
  --marker='✓' \
  --info=inline-right \
  --preview='eza --tree --level 2 --group-directories-first --color=always --icons=always 2..}' \
  --preview-window='right:50%:border-rounded:wrap' \
  --bind='ctrl-/:toggle-preview'"

  eval "$(zoxide init bash)"
fi
