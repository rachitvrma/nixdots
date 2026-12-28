# 1. Prepare for a new install

Do this on the **old** system. The install erases `/dev/nvme0n1`. Store backups on an encrypted external drive, never in this repo.

In the commands below, `$B` is your backup directory. In fish, use `set B /run/media/krish/DRIVE/backup`; in bash, `B=/run/media/krish/DRIVE/backup`.

## GPG

```bash
mkdir -p $B/gpg
gpg --export --armor > $B/gpg/public.asc
gpg --export-secret-keys --armor > $B/gpg/private.asc
gpg --export-ownertrust > $B/gpg/ownertrust.txt
cp -r ~/.gnupg/openpgp-revocs.d $B/gpg/
```

## SSH and agenix keys

```bash
mkdir -p $B/ssh-host
sudo cp /etc/ssh/ssh_host_ed25519_key /etc/ssh/ssh_host_ed25519_key.pub $B/ssh-host/
cp -r ~/.ssh $B/ssh-user
```

You need at least one private key listed in `agenix-rules.nix`: the host key, or your user key. See [secrets](../secrets.md).

## Data

- [ ] `~/Notes`, `~/Documents`, `~/Projects`, `~/Pictures`, `~/Videos`, `~/Music`, `~/Misc`
- [ ] Taskwarrior: `~/.local/share/task`
- [ ] Miniflux feeds: export OPML from <http://127.0.0.1:8080>
- [ ] Password store: `gopass sync`, or copy the store
- [ ] Browser bookmarks and Firefox profile or Sync login
- [ ] VM disks in `/var/lib/libvirt/images`

## Repository

- [ ] Commit and push everything (`jj st`, then push)
- [ ] Unpushed work in other repos is pushed or copied
- [ ] Test that the backup opens and the files are readable
