{ config, lib, ... }:
let
  cfg = config.profiles.monitoring;
in
{
  options.profiles.monitoring.tools = lib.mkOption {
    type = lib.types.listOf (lib.types.enum [ "fastfetch" ]);
  };

  config.programs.fastfetch = lib.mkIf (lib.elem "fastfetch" cfg.tools) {
    enable = true;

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
