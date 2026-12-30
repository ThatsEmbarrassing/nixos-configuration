{
  hostProfiles,
  lib,
  cosmicLib,
  ...
}:
let
  panelsSource = rec {
    dir = ./panels;
    files = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) (
      builtins.readDir dir
    );
  };

  panels = lib.mapAttrsToList (
    name: _: import (panelsSource.dir + "/${name}") { inherit (cosmicLib.cosmic) mkRON; }
  ) panelsSource.files;
in
{
  config = lib.mkIf (hostProfiles.profiles.gui.session == "cosmic") {
    xdg.configFile."cosmic/io.github.cosmic_utils.minimon-applet-dock" = {
      source = ./applets/minimon;
      recursive = true;
      force = true;
    };

    wayland.desktopManager.cosmic = {
      inherit panels;

      enable = true;
    };
  };
}
