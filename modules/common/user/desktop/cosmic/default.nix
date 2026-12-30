{
  hostProfiles,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./config.nix
  ];

  config = lib.mkIf (hostProfiles.profiles.gui.session == "cosmic") {
    home.packages = [
      pkgs.cosmic-ext-applet-minimon
    ];
  };
}
