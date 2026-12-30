{ lib, config, ... }:
let
  cfg = config.profiles.apps.terminals.cosmic-terminal;

  associations = lib.genAttrs cfg.xdg.mime.types (_: cfg.xdg.mime.entry);
in
{
  xdg.mimeApps = lib.mkIf cfg.enable {
    associations.added = associations;
    defaultApplications = lib.mkIf cfg.isDefault associations;
  };
}
