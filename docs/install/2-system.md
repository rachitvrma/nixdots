# 2. Install NixOS

Assumes the NixOS installer is already written to a USB drive.

> [!NOTE]
> To write the ISO with Caligula:
>
> `caligula burn path/to/nixos.iso`
>
> It prompts for the target drive. Check the drive carefully, since it will be overwritten.

## 1. Boot and connect

Boot the USB in UEFI mode. Connect to the network (`nmtui` for Wi-Fi), then:

```bash
ping -c 3 nixos.org
nix-shell -p git
```

## 2. Set the keyboard layout

The installed system uses Colemak-DH, including at the boot passphrase prompt. Set it **before** creating the passphrase so both match:

```bash
sudo loadkeys mod-dh-ansi-us
```

## 3. Clone

```bash
git clone <REPO-URL> ~/nixos
cd ~/nixos
```

## 4. Check the target

```bash
lsblk -o NAME,SIZE,MODEL
```

The disk must match `device` in `_disko-config.nix`.

**New hardware only:**

```bash
nixos-generate-config --no-filesystems --show-hardware-config \
  > modules/hosts/nixpavilion/_hardware-configuration.nix
git add modules/hosts/nixpavilion/_hardware-configuration.nix
```

## 5. Partition, encrypt and mount (destructive)

```bash
sudo nix --experimental-features "nix-command flakes" \
  run github:nix-community/disko -- \
  --mode destroy,format,mount --flake .#nixpavilion
```

Choose a strong LUKS passphrase. Verify with `lsblk -f` and `findmnt -R /mnt`.

## 6. Restore the SSH host key

agenix decrypts with this key, and `services.openssh` is not enabled, so do not expect NixOS to create it.

```bash
sudo mkdir -p /mnt/etc/ssh
sudo cp /path/to/backup/ssh-host/ssh_host_ed25519_key* /mnt/etc/ssh/
sudo chmod 600 /mnt/etc/ssh/ssh_host_ed25519_key
```

No backup? Follow [new host key](../secrets.md#new-host-key) before continuing.

## 7. Install

```bash
sudo nixos-install --flake .#nixpavilion --no-root-passwd
```

This leaves root locked. Use `sudo` from your user.

> [!NOTE]
> `just nixos-install` runs disko and `nixos-install`, but without `--no-root-passwd`.

## 8. Copy the repo and reboot

```bash
sudo cp -a ~/nixos /mnt/etc/nixos
sudo reboot
```

## 9. First login

Unlock with the passphrase, log in as `krish` (initial password `1234`), and immediately run:

```bash
passwd
cd /etc/nixos
./scripts/nixos/move-config.sh   # moves repo to ~/etc/nixos, leaves a symlink
cd ~/etc/nixos
```

Next: [dotfiles](3-dotfiles.md).
