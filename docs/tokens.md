# GitHub Tokens (Nix, tack, devenv)

## Why

Without a GitHub token, unauthenticated requests hit a 60 req/hr limit (shared on NAT IPs) and trigger warnings in Nix, `devenv`, and `tack`. Authenticating raises the limit to 5,000 req/hr and allows fetching private repos.

Tokens are kept **outside** this repository (not managed by Stow or agenix).

## 1. Nix / tack (`access-tokens`)

Run the helper script once from the repo root:

```bash
./scripts/generate-nix-access-tokens.sh
```

This runs `nix-auth login` and writes `access-tokens = github.com=...` into `~/.config/nix/nix.conf`. Because `programs.tack.nixConfTokens = true` is set in `modules/nixsettings.nix`, `tack` picks up that same token automatically—no `TACK_TOKENS` env var is normally needed.

Verify:

```bash
grep -q '^access-tokens' ~/.config/nix/nix.conf && echo "configured"
tack update
```

## 2. `devenv` / `GH_TOKEN` (only if it still warns)

Avoid putting a **read-only** PAT into a global `GH_TOKEN`, since `gh` prefers `GH_TOKEN` over its stored login and Git uses `gh auth git-credential` for HTTPS pushes.

Two simple options:

- **Per command (no extra files):**

  ```fish
  GH_TOKEN=(gh auth token) devenv shell
  ```

- **Local untracked Fish file (if you want it automatic):**
  Create `~/.config/fish/conf.d/99-local-tokens.fish` (not inside `dotfiles/`) and run `chmod 600` on it:

  ```fish
  # Untracked local file — do not commit or stow.
  # Use a token with the same access you need for gh/git, or keep it scoped per command.
  set -gx GH_TOKEN "your_github_token_here"
  ```

## 3. `TACK_TOKENS` (only if `tack` still warns)

If `tack` still complains despite `nix.conf` having `access-tokens`, check `tack --help` (or `tack update --help`) for the exact format it expects, then export `TACK_TOKENS` in the same untracked `~/.config/fish/conf.d/99-local-tokens.fish` file.

## On a fresh install

1. Re-run `./scripts/generate-nix-access-tokens.sh`.
2. Recreate `~/.config/fish/conf.d/99-local-tokens.fish` only if `devenv` or `tack` warns again.
