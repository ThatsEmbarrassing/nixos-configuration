{ lib, ... }:
{
  options.profiles.common.gui.enable =
    lib.mkEnableOption "common gui apps (like browsers, messengers, etc.)";

  imports = [
    ./packages.nix
    ./telegram.nix
    ./vivaldi.nix
    ./throne.nix
    ./mpv.nix
  ];

}
