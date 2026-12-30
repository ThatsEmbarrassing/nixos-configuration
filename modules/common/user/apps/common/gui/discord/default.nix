{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.apps.messengers.discord;
in
{
  imports = [
    ./options.nix
  ];

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [ discord ];
  };
}
