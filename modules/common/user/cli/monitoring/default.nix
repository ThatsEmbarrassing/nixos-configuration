{ lib, ... }: {
  options.profiles.monitoring.cli.enable =
    lib.mkEnableOption "enhanced utilities for system monitoring"
    // {
      default = true;
    };

  imports = [
    ./btop.nix
    ./fastfetch.nix
  ];
}
