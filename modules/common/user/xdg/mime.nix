{ config, lib, ... }:
let
  mkAssociations = mimeTypes: apps: lib.genAttrs mimeTypes (_: apps);

  cosmic = {
    files = "com.system76.CosmicFiles.desktop";
    terminal = "com.system76.CosmicTerm.desktop";
  };

  vivaldi = "vivaldi-stable.desktop";
  mpv = "mpv.desktop";
  zed = "dev.zed.Zed.desktop";
  kitty = "kitty.desktop";

  entries = {
    directories = mkAssociations [ "inode/directory" ] cosmic.files;

    web = mkAssociations [ "text/html" "x-scheme-handler/http" "x-scheme-handler/https" ] vivaldi;

    media.videos = mkAssociations [
      "video/mp4"
      "video/x-matroska"
      "video/matroska"
      "video/webm"
    ] mpv;

    text = mkAssociations [ "text/plain" "text/markdown" "application/json" ] zed;

    terminal = mkAssociations [
      "x-scheme-handler/terminal"
      "application/x-terminal-emulator"
    ] (lib.optional config.programs.kitty.enable kitty ++ [ cosmic.terminal ]);
  };

  defaultApplications = lib.mkMerge [
    entries.directories
    entries.terminal
    (lib.mkIf config.profiles.common.gui.enable entries.web)
    (lib.mkIf config.programs.mpv.enable entries.media.videos)
    (lib.mkIf config.programs.zed-editor.enable entries.text)
  ];
in
{
  xdg.mimeApps = {
    inherit defaultApplications;

    enable = true;

    associations.added = defaultApplications;
  };
}
