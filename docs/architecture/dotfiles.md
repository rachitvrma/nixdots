# Dotfiles

Each directory in `dotfiles/` is a Stow package. A `dot-` prefix becomes `.` in `$HOME`. Folding is disabled, so files are linked one by one.

```bash
just packages            # list packages
just dry emacs            # preview
just install emacs foot   # link selected
just install             # link everything
just uninstall emacs      # remove links, keep sources
just delete emacs         # remove links AND delete sources
```

Existing files that would conflict are renamed to `*.pre-stow`.

## Packages

- `aria2`
- `bash`
- `bat`
- `cava`
- `direnv`
- `dprint`
- `editorconfig`
- `environment.d`
- `equibop`
- `fastfetch`
- `fontconfig`
- `fzf`
- `gh`
- `git`
- `gnupg`
- `gtk`
- `htop`
- `impala`
- `jj`
- `matplotlib`
- `mimeapps`
- `mpv`
- `nix`
- `noctalia-stack`
- `nwg-look`
- `qt`
- `qutebrowser`
- `rmpc`
- `ssh`
- `tealdeer`
- `udiskie`
- `wget`
- `wgetpaste`
- `xdg-user-dirs`
- `xsettingsd`
- `yt-dlp`
- `zathura`

`noctalia-stack` holds Umbriel, Noctalia, Luciole and the portal settings.
