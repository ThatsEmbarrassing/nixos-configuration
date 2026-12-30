{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.apps.common.throne;
in
{
  imports = [
    ./options.nix
  ];

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [ throne ];
  };
}
