# Secrets (agenix)

| Item                         | Location                                  |
| ---------------------------- | ----------------------------------------- |
| Recipients                   | `modules/agenix/secrets/agenix-rules.nix` |
| Encrypted files              | `modules/agenix/secrets/*.age`            |
| Decryption key on the system | `/etc/ssh/ssh_host_ed25519_key`           |

Each secret is encrypted to your user SSH key and the host key. At activation the host key decrypts it. The only secret today is `miniflux-admin.age`.

## Edit a secret

```bash
cd ~/etc/nixos/modules/agenix/secrets
RULES=./agenix-rules.nix agenix -e miniflux-admin.age -i ~/.ssh/id_ed25519
```

In fish, prefix the command with `env`. `-i` needs a private key **file**.

## New host key

Use this when the old host key is lost. You need the user private key from your backup. On the installer, after disko:

```bash
sudo mkdir -p /mnt/etc/ssh
sudo ssh-keygen -A -f /mnt
cat /mnt/etc/ssh/ssh_host_ed25519_key.pub
```

Put that public key in `agenix-rules.nix` as `nixpavilion`, then rekey and return to the install:

```bash
cd ~/etc/nixos/modules/agenix/secrets
env RULES=./agenix-rules.nix nix --experimental-features "nix-command flakes" \
  run github:ryantm/agenix -- -r -i /path/to/id_ed25519
cd ~/etc/nixos
git add modules/agenix
```

If both private keys are lost, the secret cannot be decrypted. Delete the `.age` file and create it again with `agenix -e`. It must contain `ADMIN_USERNAME=...` and `ADMIN_PASSWORD=...`.

## Taskwarrior Set Up

Create a random `uuid` using `uuidgen` command.
```bash
uuidgen
```

Then create an encryption secret using this `openssl` command.
```bash
openssl rand -base64 32
```

Put those both values in `~/.config/task/sync.taskrc` along with the URL.
```conf
sync.server.url=http://127.0.0.1:10222
sync.server.client_id=<YOUR_UUID_HERE>
sync.encryption_secret=<YOUR_ENCRYPTION_SECRET>
```
