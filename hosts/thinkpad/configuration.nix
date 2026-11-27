{ lib, pkgs, ... }:
{
  imports = [
    ../../modules/steam.nix
    ../../modules/happ.nix
  ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "usb_storage"
    "tpm_tis"
    "tpm_crb"
  ];
  boot.initrd.kernelModules = [ "amdgpu" ];

  # Newest kernel: amd_pstate on 6.18 rejects per-policy boost writes.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # tuned instead of power-profiles-daemon, which fails to switch profiles
  # here ("Error writing .../policyN/boost: Invalid argument"). ppdSupport
  # keeps the power-profiles-daemon D-Bus API that kirin uses.
  services.power-profiles-daemon.enable = lib.mkForce false;
  services.tuned = {
    enable = true;
    ppdSupport = true;
  };

  # A laptop: sleep, then hibernate once the battery runs low.
  kirin.sleep.thenHibernate = true;
}
