{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.desktop;
in
{
  imports = [
    ./config.nix
  ];

  config = lib.mkIf cfg.enable {
    home.packages = [
      pkgs.cosmic-ext-applet-minimon
    ];
  };
}
