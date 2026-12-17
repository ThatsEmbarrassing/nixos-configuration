{ config, ... }:
let
  cfg = config.profiles.monitoring.cli;
in
{
  programs.fastfetch = {
    inherit (cfg) enable;

    settings = {
      logo = {
        type = "auto";
      };

      display = {
        separator = " -> ";
      };

      modules = [
        "title"
        "separator"
        "os"
        "kernel"
        "uptime"
        "packages"
        "shell"
        "resolution"
        "de"
        "wm"
        "terminal"
        "cpu"
        "gpu"
        "memory"
        "colors"
      ];
    };
  };
}
