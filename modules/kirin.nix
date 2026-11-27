# The shell (github:AleXxi1337/kirin): Hyprland, the greetd session, the
# lock screen's PAM service, sound, network, Bluetooth, UPower, power
# profiles, portals, fonts, the quiet boot and the shell's packages. The
# shell's files are the checkout in ~/.kirin, linked into the home
# directory at each login. A host adds its own (kirin.sleep…).
{ hostname, username, ... }:
{
  kirin = {
    enable = true;
    user = username;

    # Settings → Update: this flake, not /etc/nixos.
    update = {
      flake = "/home/${username}/nixos-config";
      host = hostname;
    };

    # A swapfile as big as the RAM, for hibernation.
    hibernation.enable = true;

    # Preserve battery health (Settings → Power): charge below 70%, up to 75%.
    battery.chargeLimit = [ 70 75 ];

    # Arial, Times New Roman… (unfree; allowed in nix.nix). OnlyOffice
    # doesn't see system fonts: home/corefonts.nix copies them for it.
    fonts.microsoft = true;
  };
}
