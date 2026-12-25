{ lib, ... }:
{
  options.profiles.common.gui.enable =
    lib.mkEnableOption "common gui apps (like browsers, messengers, etc.)"
    // {
      default = true;
    };

  imports = [
    ./packages.nix
    ./telegram.nix
    ./throne.nix
    ./mpv.nix
  ];

}
