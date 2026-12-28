# Dotfiles

Each directory in `dotfiles/` is a Stow package. A `dot-` prefix becomes `.` in `$HOME`. Folding is disabled, so files are linked one by one.

```bash
just packages            # list packages
just dry nvim            # preview
just install nvim kitty  # link selected
just install             # link everything
just uninstall nvim      # remove links, keep sources
just delete nvim         # remove links AND delete sources
```

Existing files that would conflict are renamed to `*.pre-stow`.

## Packages

- `aerc`
- `aria2`
- `aria2p`
- `bash`
- `bat`
- `bottom`
- `btop`
- `cava`
- `direnv`
- `dprint`
- `editorconfig`
- `environment.d`
- `equibop`
- `fastfetch`
- `fish`
- `fontconfig`
- `fzf`
- `gh`
- `git`
- `gnupg`
- `gtk`
- `htop`
- `iamb`
- `impala`
- `jj`
- `kitty`
- `lazygit`
- `lsd`
- `matplotlib`
- `mimeapps`
- `mpd`
- `mpv`
- `nix`
- `noctalia-stack`
- `nvim`
- `nwg-look`
- `qt`
- `qutebrowser`
- `rmpc`
- `ssh`
- `starship`
- `task`
- `tealdeer`
- `television`
- `udiskie`
- `wget`
- `wgetpaste`
- `xdg-user-dirs`
- `xsettingsd`
- `yazi`
- `yt-dlp`
- `zathura`
- `zk`

`noctalia-stack` holds Umbriel, Noctalia, Luciole and the portal settings.
