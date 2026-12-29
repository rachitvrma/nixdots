status is-interactive; or return

set -gx GPG_TTY (tty)

command -q tv; and tv init fish | source
command -q carapace; and carapace _carapace fish | source
command -q pay-respects; and pay-respects fish --alias | source

# FZF: source noctalia's fzf template
if command -q fzf
    if test -f ~/.config/fzf/themes/noctalia.fish
        source ~/.config/fzf/themes/noctalia.fish
    end
end

command -q starship; and starship init fish | source
command -q direnv; and direnv hook fish | source
command -q devenv; and devenv hook fish | source
command -q nix-your-shell; and nix-your-shell fish | source
# zoxide stays last
# Modifies stuff for zoxide fzf
set -gx _ZO_FZF_OPTS "$FZF_DEFAULT_OPTS \
  --height=45% \
  --layout=reverse \
  --border=rounded \
  --border-label=' zoxide ' \
  --border-label-pos=3 \
  --prompt='⟫ ' \
  --pointer='▌' \
  --marker='✓' \
  --info=inline-right \
  --preview='eza --tree --level 2 --group-directories-first --color=always --icons=always {2..}' \
  --preview-window='right:50%:border-rounded:wrap' \
  --bind='ctrl-/:toggle-preview'"

command -q zoxide; and zoxide init fish | source
