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
    # Containers (Docker: modules/virtualization.nix).
    lazydocker
    unstablePkgs.claude-code
    unstablePkgs.codex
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

    # Theming (GTK is kirin's: adw-gtk3 in its colours)
    qt6Packages.qt6ct
    libsForQt5.qt5ct

    jellyfin-media-player

    unstablePkgs.vscode
  ];
}
