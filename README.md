# NixOS Config

NixOS 26.05 with Secure Boot (lanzaboote), LUKS encryption, TPM2 auto-unlock, Btrfs.

## Hosts

| Name     | Disk          | User |
|----------|---------------|------|
| desktop  | /dev/nvme0n1  | user |
| thinkpad | /dev/nvme0n1  | user |

## Layout

```
flake.nix               inputs and hosts (mkHost)
modules/                what every host gets (default.nix imports them)
  nix.nix               nix settings, caches
  boot.nix              Secure Boot (lanzaboote)
  system.nix            hostname, locale, user, base packages
  kirin.nix             the shell (github:AleXxi1337/kirin)
  audio.nix bluetooth.nix input.nix printing.nix
  virtualization.nix flutter.nix
  steam.nix happ.nix    host-only: imported by a host's configuration.nix
hosts/<name>/           disk layout (disko), hardware, host-only modules
home/user.nix           home-manager: the user's apps
```

## Installation

### 1. Get the config

```bash
git clone https://github.com/AleXxi1337/nixos-config
cd nixos-config
```

### 2. Expand nix store tmpfs

```bash
sudo mount -o remount,size=8G /nix/.rw-store
```

### 3. Partition and format

```bash
sudo nix --experimental-features "nix-command flakes" \
  run github:nix-community/disko -- \
  --mode destroy,format,mount \
  --flake .#<host>
```

> **Warning:** this will wipe the disk completely.

### 4. Install NixOS

```bash
sudo nixos-install --flake .#<host>
```

## Post-install: TPM2 auto-unlock

```bash
sudo systemd-cryptenroll \
  --tpm2-device=auto \
  --tpm2-pcrs=0+7 \
  /dev/disk/by-partlabel/disk-main-root
```
