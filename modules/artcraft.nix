{ lib, pkgs, ... }:
let
  pname = "artcraft-launcher";
  version = "0.20.7";
  appId = "ai.storyteller.artcraft-launcher";
  src = pkgs.fetchurl {
    url = "https://github.com/storytold/craft-launcher/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
    sha256 = "01a440781d586a58c55624e7e8b1536d13ddc4339f1debb396d76baf7ca79c42";
  };
  contents = pkgs.appimageTools.extractType2 {
    inherit pname version src;
  };
  launcher = pkgs.appimageTools.wrapType2 {
    inherit pname version src;

    # Nix installs the desktop entry; AppRun must not create a user override.
    profile = ''
      export ARTCRAFT_LAUNCHER_NO_DESKTOP_INTEGRATION=1
    '';

    extraPkgs = p: [ p.flatpak ];

    extraInstallCommands = ''
      install -Dm644 ${contents}/usr/share/applications/${appId}.desktop \
        $out/share/applications/${appId}.desktop
      substituteInPlace $out/share/applications/${appId}.desktop \
        --replace-fail "TryExec=artcraft-launcher" "TryExec=$out/bin/artcraft-launcher" \
        --replace-fail "Exec=artcraft-launcher" "Exec=$out/bin/artcraft-launcher"
      mkdir -p $out/share/icons
      cp -r ${contents}/usr/share/icons/hicolor $out/share/icons/
    '';

    meta = {
      description = "Install, update and launch the Craft App Suite";
      homepage = "https://github.com/storytold/craft-launcher";
      license = with lib.licenses; [
        mit
        asl20
      ];
      platforms = [ "x86_64-linux" ];
      mainProgram = pname;
    };
  };
in
{
  environment.systemPackages = [ launcher ];

  # Craft apps downloaded by the launcher can run directly as AppImages.
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
