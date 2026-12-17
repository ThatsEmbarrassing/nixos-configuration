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
      just
    ];

    programs.zsh.shellAliases = {
      j = "just";
      jl = "just --list";
      jc = "just --choose";
      jd = "just --dry-run";
      js = "just --show";
      je = "just --edit";
    };
  };
}
