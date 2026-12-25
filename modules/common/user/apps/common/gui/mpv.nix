{ config, pkgs, ... }:
let
  cfg = config.profiles.common.gui;
in
{
  programs.mpv = {
    inherit (cfg) enable;

    scripts = with pkgs.mpvScripts; [
      uosc
      thumbfast
      mpris
    ];

    config = {
      profile = "high-quality";
      vo = "gpu-next";
      hwdec = "auto";

      osc = false;
      osd-bar = false;
      border = false;

      save-position-on-quit = true;

      slang = "ru,en";
      alang = "ru,en,ja";
    };

    bindings = {
      "WHEEL_UP" = "add volume 2";
      "WHEEL_DOWN" = "add volume -2";

      "h" = "seek -5";
      "l" = "seek 5";
      "H" = "seek -30";
      "L" = "seek 30";
    };
  };
}
