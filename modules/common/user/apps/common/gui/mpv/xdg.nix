{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  cfg = config.profiles.apps;

  mkAssociations =
    app:
    let
      inherit (app.xdg.mime) types entry;

      associations = lib.genAttrs types (_: [ entry ]);
    in
    lib.mkIf app.enable {
      associations.added = associations;
      defaultApplications = lib.mkIf app.isDefault associations;
    };
in
{
  xdg.mimeApps = lib.mkIf hostProfiles.profiles.gui.enable (
    lib.mkMerge [
      (mkAssociations cfg.audioPlayers.mpv)
      (mkAssociations cfg.videoPlayers.mpv)
    ]
  );
}
