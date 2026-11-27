# Secure Boot (lanzaboote, in place of systemd-boot), with LUKS unlocked by
# the TPM (README). The quiet boot and its splash are kirin's
# (kirin.boot.splash).
{ lib, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    autoGenerateKeys.enable = true;
    autoEnrollKeys = {
      enable = true;
      includeMicrosoftKeys = true;
    };
  };

  boot.blacklistedKernelModules = [ "serial8250" ];

  environment.systemPackages = with pkgs; [
    sbctl
    tpm2-tools
  ];
}
