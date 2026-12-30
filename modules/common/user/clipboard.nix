{
  hostProfiles,
  lib,
  pkgs,
  ...
}:
{
  config = lib.mkIf hostProfiles.profiles.gui.enable {
    home.packages = with pkgs; [
      wl-clipboard
      xclip
    ];
  };
}
