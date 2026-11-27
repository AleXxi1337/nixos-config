{ pkgs, username, ... }:
let
  buildToolsVersion = "36.0.0";

  androidComposition = pkgs.androidenv.composeAndroidPackages {
    cmdLineToolsVersion = "latest";
    platformToolsVersion = "latest";
    buildToolsVersions = [
      buildToolsVersion
      "35.0.0"
    ];
    platformVersions = [
      "34"
      "35"
      "36"
    ];
    includeNDK = true;
    ndkVersions = [
      "27.0.12077973"
      "28.2.13676358"
    ];
    includeCmake = true;
    cmakeVersions = [ "3.22.1" ];
    includeEmulator = true;
    includeSystemImages = true;
    systemImageTypes = [ "google_apis_playstore" ];
    abiVersions = [ "x86_64" ];
  };

  androidSdk = androidComposition.androidsdk;
  sdkRoot = "${androidSdk}/libexec/android-sdk";
in
{
  nixpkgs.config.android_sdk.accept_license = true;

  programs.java = {
    enable = true;
    package = pkgs.jdk17;
  };

  # Gradle downloads prebuilt binaries (aapt2 etc.) that expect an FHS system
  programs.nix-ld.enable = true;

  users.users.${username}.extraGroups = [ "kvm" ];

  environment.systemPackages = with pkgs; [
    flutter
    androidSdk
    android-tools
    android-studio
  ];

  environment.variables = {
    ANDROID_HOME = sdkRoot;
    ANDROID_SDK_ROOT = sdkRoot;
    ANDROID_NDK_ROOT = "${sdkRoot}/ndk-bundle";
    CHROME_EXECUTABLE = "${pkgs.chromium}/bin/chromium";
    GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${sdkRoot}/build-tools/${buildToolsVersion}/aapt2";
  };
}
