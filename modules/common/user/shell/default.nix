{ lib, ... }: {
  options.profiles.shell.enable = lib.mkEnableOption "enhanced shell utilities and customization" // {
    default = true;
  };

  imports = [
    ./starship.nix
    ./zellij.nix
    ./kitty.nix
  ];

}
