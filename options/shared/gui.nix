{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.gui;
in
{
  options.profiles.gui = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether a graphical environment is enabled.";
    };

    session = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = ''
        Graphical session to enable;
        Set to `null` to disable the graphical environment.
      '';
    };
  };

  config.profiles.gui.enable = cfg.session != null;
}
