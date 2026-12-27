#!/usr/bin/env bash
set -euo pipefail

for dir in "$HOME/.gnupg" "$HOME/.ssh"; do
    if [[ -d "$dir" ]]; then
        chmod 700 -- "$dir"
    fi
done

for file in \
    "$HOME/.ssh/config" \
    "$HOME/.config/aerc/accounts.conf"; do
    if [[ -f "$file" || -L "$file" ]]; then
        chmod 600 -- "$file"
    fi
done
