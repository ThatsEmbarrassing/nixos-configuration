{ lib, ... }: {
  options.profiles.shell.enable = lib.mkEnableOption "enhanced shell utilities and customization";

  imports = [
    ./starship.nix
    ./zellij.nix
    ./kitty.nix
  ];

}
