# Maintenance

## Update

```bash
just update
just check
just switch
```

Old generations are cleaned automatically by `nh` (keeps 5, and anything from the last 3 days). Run `just clean` to do it now. Btrfs scrub runs weekly.

## Hibernation does not resume

Run `just resume-offset`, set `resumeOffset` in `_hibernation.nix`, and rebuild.

## Stow backups

List them:

```bash
find ~ -path ~/.local/share/Trash -prune -o -name '*.pre-stow*' -print
```

After reviewing the list, move them to the trash:

```bash
find ~ -path ~/.local/share/Trash -prune -o -name '*.pre-stow*' -prune -exec trash-put {} +
```

Use `trash-list` and `trash-restore` to recover one.
