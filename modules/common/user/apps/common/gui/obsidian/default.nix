{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.apps.common.obsidian;
in
{
  imports = [
    ./options.nix
  ];

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [ obsidian ];
  };
}
