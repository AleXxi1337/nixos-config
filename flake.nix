{
  description = "My NixOS configs";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    happ-nixos = {
      url = "github:MrShitFox/happ-nixos";
      flake = false;
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The shell: kirin.enable (modules/desktop.nix). Not following our
    # nixpkgs: Hyprland and its titlebar plugin come from kirin's own.
    kirin.url = "github:AleXxi1337/kirin";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      disko,
      lanzaboote,
      zen-browser,
      kirin,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      unstablePkgs = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };

      # A host: modules/ (what every host gets), then hosts/<name>/ (its
      # disk, hardware and host-only modules), then home/<user>.nix.
      mkHost =
        { hostname, username }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs hostname username unstablePkgs; };
          modules = [
            lanzaboote.nixosModules.lanzaboote
            disko.nixosModules.disko
            kirin.nixosModules.default
            home-manager.nixosModules.home-manager

            ./modules
            ./hosts/${hostname}/disk-config.nix
            ./hosts/${hostname}/configuration.nix

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.${username} = import ./home/${username}.nix;
              home-manager.extraSpecialArgs = {
                inherit username unstablePkgs;
                zenBrowser = zen-browser.packages.${system}.default;
              };
            }
          ];
        };
    in
    {
      nixosConfigurations = {
        desktop = mkHost {
          hostname = "desktop";
          username = "user";
        };
        thinkpad = mkHost {
          hostname = "thinkpad";
          username = "user";
        };
      };
    };
}
