{ username, ... }:
{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  # Virtual machines (virt-manager on libvirt/QEMU): testing kirin's install
  # on a clean NixOS. 3D graphics (virtio-gpu with virgl) for Hyprland.
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  users.users.${username}.extraGroups = [ "libvirtd" ];
}
