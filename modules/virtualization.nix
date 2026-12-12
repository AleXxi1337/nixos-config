{ username, ... }:
{
  # Docker: the daemon, `docker` and compose; the user in its group (which
  # is as good as root: the daemon runs containers as root).
  virtualisation.docker.enable = true;

  # Podman too, as `podman` (not as `docker`: that's Docker's now).
  virtualisation.podman = {
    enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  # Virtual machines (virt-manager on libvirt/QEMU): testing kirin's install
  # on a clean NixOS. 3D graphics (virtio-gpu with virgl) for Hyprland.
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  users.users.${username}.extraGroups = [
    "docker"
    "libvirtd"
  ];
}
