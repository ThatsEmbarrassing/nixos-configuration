{ lib, ... }: {
  options.profiles.monitoring.enable = lib.mkEnableOption "enhanced utilities for system monitoring";

  imports = [
    ./btop.nix
    ./fastfetch.nix
  ];
}
