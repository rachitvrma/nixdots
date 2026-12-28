# Architecture overview

```
flake.nix            imports every module under modules/
Justfile             entry point for all commands
.tack/               input pins (pins.toml) and lock file
.stowrc              Stow settings
modules/             system configuration
  hosts/nixpavilion/ host-only files
  users/             user accounts
  agenix/            secrets
dotfiles/            one Stow package per application
scripts/             helpers called by just
pkgs/                local packages
docs/                this documentation
```

The repo has two independent layers:

| Layer | Source | Apply with |
|---|---|---|
| System | `modules/` | `just switch` |
| User configuration | `dotfiles/` | `just install` |

It lives at `~/etc/nixos`, with `/etc/nixos` symlinked to it. `nh` expects that path.
