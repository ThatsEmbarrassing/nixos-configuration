{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.development.cli;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      httpie
    ];
  };
}
