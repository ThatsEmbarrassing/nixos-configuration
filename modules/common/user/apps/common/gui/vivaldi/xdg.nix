{ lib, config, ... }:
let
  cfg = config.profiles.apps.browsers.vivaldi;
in
{
  xdg.mimeApps =
    let
      inherit (cfg.xdg.mime) types entry;

      associations = lib.genAttrs types (_: entry);
    in
    lib.mkIf cfg.enable {
      associations.added = associations;
      defaultApplications = lib.mkIf cfg.isDefault associations;
    };
}
