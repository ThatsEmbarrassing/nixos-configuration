{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.common.gui;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      obsidian
      discord
      vivaldi
      vivaldi-ffmpeg-codecs
    ];
  };
}
