# Tool initialisation. Loaded last on purpose: starship, direnv and zoxide all
# hook PROMPT_COMMAND, and zoxide should come after the others.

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

# Direnv
if have direnv; then
  eval "$(direnv hook bash)"
fi

# Nix Devenv initialization
if have devenv; then
  eval "$(devenv hook bash)"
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
