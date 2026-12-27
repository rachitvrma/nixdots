set shell := ["bash", "-euo", "pipefail", "-c"]

host := "nixpavilion"

# Show available recipes.
default:
    @just --list

# --- Dotfiles (GNU Stow) ----------------------------------------------------

# Install every package, or only the packages supplied as arguments.
install *packages:
    "{{justfile_directory()}}/scripts/stow/stow-install.sh" {{packages}}
    "{{justfile_directory()}}/scripts/fix-home-permissions.sh"

# Uninstall all packages (with confirmation), or selected packages.
uninstall *packages:
    "{{justfile_directory()}}/scripts/stow/stow-uninstall.sh" {{packages}}

# Unstow selected packages, then permanently delete their source directories.
delete *packages:
    "{{justfile_directory()}}/scripts/stow/stow-delete.sh" {{packages}}

# Preview installation without changing anything.
dry *packages:
    "{{justfile_directory()}}/scripts/stow/stow-dry-run.sh" {{packages}}

# List available Stow packages.
packages:
    @find "{{justfile_directory()}}/dotfiles" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort

# Apply secure permissions to ~/.gnupg and ~/.ssh.
permissions:
    "{{justfile_directory()}}/scripts/fix-home-permissions.sh"

# Install or update Fish plugins via Fisher.
fisher:
    "{{justfile_directory()}}/scripts/30-install-fisher.sh"

# --- NixOS ------------------------------------------------------------------

# Evaluate and build the system without switching.
build:
    nh os build . -H {{ host }}

switch:
    nh os switch . -H {{ host }}

# Every flake output, evaluated (catches option typos before a switch).
check:
    nix flake check --no-build

# Inputs are pinned by tack (.tack/pins.toml), not by a flake.lock.
update:
    tack update

fmt:
    nix fmt

# Clean all the rebuilt generations.
clean:
    nh clean all

# Install onto a blank disk: partitions, encrypts, creates the swapfile.
# DESTROYS /dev/nvme0n1. Run from the NixOS installer.
nixos-install:
    sudo nix run github:nix-community/disko -- --mode destroy,format,mount --flake .#{{ host }}
    sudo nixos-install --flake .#{{ host }}

# Only needed if hibernation does not resume (see _hibernation.nix).
resume-offset:
    "{{justfile_directory()}}/scripts/nixos/resume-offset.sh"
