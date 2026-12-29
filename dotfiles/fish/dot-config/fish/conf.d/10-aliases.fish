status is-interactive; or return

# --- Safe defaults & transparent wrappers (keep as alias) ---
if command -q eza
    alias ls 'eza --group-directories-first --icons=auto'
    abbr -a l 'ls -l'
    abbr -a ll 'ls -l --header --git'
    abbr -a la 'ls -a'
    abbr -a lla 'ls -al --header --git'
    abbr -a lt 'ls --tree --level=2 --git-ignore'
else
    abbr -a l 'ls -l'
    abbr -a ll 'ls -lh'
    abbr -a la 'ls -a'
    abbr -a lla 'ls -lah'
end

alias rm 'rm -i'
alias cp 'cp -i'
alias mv 'mv -i'

for name in vim vi ex nano
    alias $name nvim
end
test -x /run/current-system/sw/bin/vim; and alias ovim /run/current-system/sw/bin/vim

command -q bat; and alias cat 'bat --paging=never'
command -q sl; and alias sl 'sl -dFGl'
command -q btop; and alias btop 'btop --force-utf'

# --- Shortcuts (expand inline via abbr) ---
abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
command -q fastfetch; and abbr -a ff fastfetch
