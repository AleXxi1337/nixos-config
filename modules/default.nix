# What every host gets. Host-only parts (Steam, Happ) are imported by the
# host's own configuration.nix.
{
  imports = [
    ./nix.nix
    ./boot.nix
    ./system.nix
    ./kirin.nix
    ./audio.nix
    ./bluetooth.nix
    ./input.nix
    ./printing.nix
    ./virtualization.nix
    ./flutter.nix
    ./artcraft.nix
  ];
}
