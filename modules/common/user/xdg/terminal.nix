{ config, lib, ... }: {
  xdg.terminal-exec = lib.mkIf config.programs.kitty.enable {
    enable = true;

    settings = {
      default = [
        "kitty.desktop"
        "com.system76.CosmicTerm.desktop"
      ];
    };
  };
}
