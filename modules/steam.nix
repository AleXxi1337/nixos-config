# Steam: games, and Wallpaper Engine's Workshop wallpapers for kirin.
# Sets up 32-bit graphics and the udev rules for controllers.
{ ... }:
{
  programs.steam.enable = true;

  # 32-bit games' sound.
  services.pipewire.alsa.support32Bit = true;
}
