{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.editors;
in
{
  options.profiles.editors = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether any text editors are enabled.";
    };

    installed = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = "Text editors to install.";
    };

    default = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Default text editor ($EDITOR and $VISUAL).";
    };
  };

  config = {
    profiles.editors.enable = cfg.installed != [ ];

    assertions = [
      {
        assertion = cfg.default != null -> builtins.elem cfg.default cfg.installed;
        message = "Default editor must be installed.";
      }
    ];
  };
}
