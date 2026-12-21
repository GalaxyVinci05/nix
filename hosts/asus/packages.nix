{ inputs, pkgs, pkgs-stable, pkgs-legacy, ... }:

{
  # List asus packages installed in system profile.
  environment.systemPackages = with pkgs; [
    audacity
    blender
    easyeffects
    # jetbrains.clion
    jetbrains.rider
    kanshi
    kdePackages.kdenlive
    # msbuild
    nvtopPackages.nvidia
    osu-lazer-bin
    # prismlauncher
    # jdk25_headless
    maven
    smartmontools
    ydotool
    unityhub

    inputs.osu-nixos.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.prismlauncher.packages.${pkgs.stdenv.hostPlatform.system}.prismlauncher
    # inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.wine-osu
    # (inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.osu-stable.override { useUmu = false; })
  ] ++ [

    # Stable/legacy packages
    # pkgs-legacy.kdePackages.kdenlive
  ];
}
