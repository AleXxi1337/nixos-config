{
  username,
  pkgs,
  unstablePkgs,
  zenBrowser,
  ...
}:
{
  imports = [ ./corefonts.nix ];

  home.username = username;
  home.homeDirectory = "/home/${username}";

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    # Browsers
    firefox
    zenBrowser
    chromium

    # Terminal
    btop
    fastfetch
    oh-my-posh

    # Dev
    neovim
    tree-sitter
    nixd
    nixfmt
    ripgrep
    lazygit
    unstablePkgs.claude-code
    uv

    #Archives
    file-roller
    p7zip
    unzip
    zip
    unrar
    gzip
    bzip2
    xz
    zstd

    # Apps
    telegram-desktop
    discord
    spotify
    pavucontrol
    qalculate-qt
    onlyoffice-desktopeditors
    kdePackages.kdeconnect-kde

    # Theming
    nwg-look
    qt6Packages.qt6ct
    libsForQt5.qt5ct
    gsettings-desktop-schemas
    (colloid-gtk-theme.override {
      colorVariants = [
        "dark"
        "light"
      ];
    })

    jellyfin-media-player

    unstablePkgs.vscode
  ];
}
