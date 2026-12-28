# nixpavilion

My single-user NixOS system and dotfiles in one repository.

- **System:** NixOS flake (flake-parts), inputs pinned with tack, disk layout with disko
- **Dotfiles:** GNU Stow, no Home Manager
- **Disk:** LUKS2 + Btrfs, TPM2 + PIN unlock
- **Desktop:** Umbriel (compositor) with Noctalia (shell and greeter)

## Daily commands

| Command                 | Does                          |
| ----------------------- | ----------------------------- |
| `just check`            | Evaluate the flake            |
| `just switch`           | Build and activate the system |
| `just update`           | Update pinned inputs          |
| `just install [pkg...]` | Stow dotfiles                 |
| `just dry [pkg...]`     | Preview Stow                  |
| `just`                  | List every recipe             |

## Documentation

Start at [docs/README.md](docs/README.md).
