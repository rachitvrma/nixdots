# 4. Post-install tasks

Do these in order, since later steps depend on the keys.

## GPG keys

```bash
gpg --import /path/to/backup/gpg/public.asc
gpg --import /path/to/backup/gpg/private.asc
gpg --import-ownertrust /path/to/backup/gpg/ownertrust.txt
gpg --list-secret-keys
just permissions
```

Git and jj sign with key `C9C615C3FD2FDB09`, and aerc uses it too.

## User SSH keys

Restore the backup, then run `just permissions`:

```bash
cp /path/to/backup/ssh-user/id_* ~/.ssh/
```

Or create a new one with `ssh-keygen -t ed25519`, add it to GitHub and Codeberg, and update `agenix-rules.nix`. `gpg-agent` provides SSH support, check with `ssh-add -L`.

## Jujutsu

Initialise jj alongside Git in the cloned repo:

```bash
cd ~/etc/nixos
jj git init --colocate
jj bookmark track main@origin
jj log
```

## Password store

aerc reads `email/gmail` from gopass.

```bash
gopass clone <PASSWORD-STORE-URL>
gopass show -o email/gmail >/dev/null && echo ok
```

## Accounts and tokens

- [ ] `gh auth login`
- [ ] [Nix GitHub token](../tokens.md). The script may write to `~/.config/nix/nix.conf`, a symlink into this repo. Run `jj diff` afterwards and keep tokens only in `access-tokens.conf`.
- [ ] Firefox sign-in, extensions
- [ ] iamb login (`@rachitvrma:matrix.org`)
- [ ] WeeChat: add networks and SASL
- [ ] Equibop login

## Services and data

- [ ] Restore data folders from the backup
- [ ] Taskwarrior: restore `~/.local/share/task`
- [ ] Notes: restore `~/Notes`
- [ ] Syncthing: the new install has a new device ID. Add it on the phone and share the `Notes` folder.
- [ ] Miniflux: log in at <http://127.0.0.1:8080>, import the OPML
- [ ] eilmeldung: connect it to that Miniflux instance
- [ ] `mpc update`
- [ ] `tldr --update`

## Security

- [ ] [Enroll TPM2 + PIN](../tpm2-pin-unlock.md)
- [ ] Back up the new LUKS header
- [ ] Delete plaintext key copies from temporary locations

## Verify

```bash
just check
just switch
systemctl --failed
systemctl --user --failed
```
