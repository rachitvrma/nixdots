# 3. Install dotfiles

As `krish`, from `~/etc/nixos`. `stow` and `just` are already installed by the system.

```bash
just dry       # preview
just install   # link everything and fix permissions
just fisher    # fish plugins, needs network
```

Log out and back in so environment variables and the desktop config load.

Check:

- [ ] `Mod+Return` opens kitty with fish
- [ ] `echo $EDITOR` prints `nvim`
- [ ] Neovim finishes downloading plugins on first launch

Review any `*.pre-stow` files, see [maintenance](../maintenance.md).

Next: [post-install](4-post-install.md).
