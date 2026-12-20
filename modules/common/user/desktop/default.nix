{ lib, ... }: {
  options.profiles.desktop.enable = lib.mkEnableOption "Enhanced modules for desktop";

  imports = [
    ./cava
    ./colors
    ./cosmic

    ./stylix.nix
  ];
}
