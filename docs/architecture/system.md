# System modules

## How modules are loaded

`flake.nix` imports every `.nix` file under `modules/` as a flake-parts module. It skips `flake.nix`, `agenix-rules.nix` and files starting with `_`.

Shared settings are exposed as `flake.nixosModules.<name>`, and the host includes all of them. `modules/meta.nix` provides `me.username` and `me.fullName`.

## Shared modules

| File | Covers |
|---|---|
| `nixos.nix` | nixpkgs config and overlays |
| `nixsettings.nix` | Lix, flakes, nh, tack, nix-index |
| `packages.nix` | System packages, shells, sudo |
| `desktop.nix` | Umbriel, Noctalia, greeter, keyring |
| `services-user.nix` | aria2, mpd, udiskie, batsignal, trash timer |
| `networking.nix` | NetworkManager, iwd, firewall |
| `sound.nix` | PipeWire |
| `power.nix` | power profiles, thermald, UPower |
| `keymap.nix` | Colemak-DH, Caps/Esc swap |
| `theme_n_fonts.nix` | Fonts, GTK and Qt |
| `xdg.nix` | XDG and portals |
| `timezone.nix` | Asia/Kolkata, locale |
| `virtualisation.nix` | libvirt and virt-manager |
| `miniflux.nix` | Local Miniflux on `127.0.0.1:8080` |
| `syncthing.nix` | Notes sync |
| `localsend.nix` | LocalSend and its firewall ports |
| `overlays.nix` | `pkgs.stable` |
| `dev.nix` | Dev shell and formatter |
| `agenix/module.nix` | Secret decryption |
| `users/krish.nix` | The user account |

## Host files (`hosts/nixpavilion/`)

| File | Covers |
|---|---|
| `default.nix` | Assembles the system |
| `_configuration.nix` | Boot, kernel, graphics, GPG agent |
| `_disko-config.nix` | ESP, LUKS, Btrfs, swapfile |
| `_hardware-configuration.nix` | Generated hardware detection |
| `_hibernation.nix` | Suspend-then-hibernate |

## Disk layout

| Part | Contents |
|---|---|
| ESP (1 GiB, `/boot`) | systemd-boot, kernels, initrds |
| LUKS `crypted` | Btrfs: `/root`, `/home`, `/nix`, `/swap` (24 GiB swapfile) |

## Adding things

- **A shared feature:** create `modules/<name>.nix` defining `flake.nixosModules.<name>`, then `git add` it.
- **Host-only settings:** add a `_name.nix` in the host folder and list it in `default.nix`.
