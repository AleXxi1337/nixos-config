{
  pkgs,
  hostname,
  username,
  ...
}:
{
  hardware.enableRedistributableFirmware = true;

  networking.hostName = hostname;
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "lp"
    ];
    hashedPassword = "$6$A1/5sUrpBBWII0Bb$7jeNdGgdzDDjbjnzHKT3F9MAeeNWOHV72eCF0n/JMDUkCaorJlWHm9xz03QvnuQtBpes5BBP36S.5WE/kpdeM/";
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;

  environment.systemPackages = with pkgs; [
    bubblewrap
    vim
    wget
    curl
    gcc
    gnumake
    nodejs
    python3
    distrobox
  ];

  services.flatpak.enable = true;

  system.stateVersion = "26.05";
}
