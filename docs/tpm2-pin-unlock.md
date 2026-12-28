# TPM2 + PIN LUKS unlock (without Secure Boot)

Unlock the root LUKS2 volume with a TPM2-backed PIN on host `nixpavilion`. The LUKS passphrase stays as the fallback.

## Scope

- The TPM rate-limits PIN guesses, and the key cannot be obtained from it without the PIN.
- Without Secure Boot, this does **not** stop someone who tampers with the unencrypted boot files and returns the laptop, because they could capture the PIN.

## 1. Check the disk and TPM

```bash
lsblk -f                                      # nvme0n1p2 should show crypto_LUKS
sudo systemd-cryptenroll --tpm2-device=list   # should list a TPM device
```

If either check fails, stop. A missing TPM usually means Intel PTT is disabled in firmware.

## 2. Check the login password

If it is still the `initialPassword` from the repo, change it:

```bash
passwd
```

## 3. Configure NixOS

In `modules/hosts/nixpavilion/_disko-config.nix`, set the LUKS `settings` block:

```nix
settings = {
  allowDiscards = true;
  crypttabExtraOpts = [ "tpm2-device=auto" "tpm2-measure-pcr=yes" ];
};
```

This does not reformat the disk.

## 4. Build and switch

```bash
just check
just switch
reboot
```

Enter the normal LUKS passphrase at this boot.

## 5. Enroll the TPM with a PIN

```bash
sudo systemd-cryptenroll \
  --tpm2-device=auto \
  --tpm2-with-pin=yes \
  --tpm2-pcrs=7+15:sha256=0000000000000000000000000000000000000000000000000000000000000000 \
  /dev/disk/by-partlabel/disk-main-luks
```

It asks for the existing passphrase, then the new PIN twice.

- PCR 7 records the Secure Boot state and keys.
- PCR 15 must still be all zeros, so the key is only released before a volume has been measured.

## 6. Verify

```bash
sudo systemd-cryptenroll /dev/disk/by-partlabel/disk-main-luks
reboot
```

The first command should list both a `password` and a `tpm2` slot. The next boot should ask for the PIN.

## 7. Back up the LUKS header

```bash
sudo cryptsetup luksHeaderBackup \
  /dev/disk/by-partlabel/disk-main-luks \
  --header-backup-file luks-header.img
```

Move it to an external drive and keep it private. **Never commit it to the repo.**

## Recovery and re-enrollment

If the PIN stops working (for example after a firmware update), unlock with the passphrase, then re-enroll:

```bash
sudo systemd-cryptenroll \
  --wipe-slot=tpm2 \
  --tpm2-device=auto \
  --tpm2-with-pin=yes \
  --tpm2-pcrs=7+15:sha256=0000000000000000000000000000000000000000000000000000000000000000 \
  /dev/disk/by-partlabel/disk-main-luks
```

Never remove the `password` slot.

If Secure Boot is enabled later, re-enroll with the same command afterwards.
