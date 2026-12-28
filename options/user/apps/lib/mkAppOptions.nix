{
  name,
  description,
  withDefault ? false,
}:
{ config, lib, ... }:
let
  inherit (lib) mkOption optionalAttrs types;

  cfg = config.profiles.apps.${name};
  plural = "${description}s";
in
{
  options.profiles.apps.${name} = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether any ${plural} are enabled.";
    };

    installed = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = "${lib.toSentenceCase plural} to install.";
    };
  }
  // optionalAttrs withDefault {
    default = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Default ${description}.";
    };
  };

  config = {
    profiles.apps.${name}.enable = cfg.installed != [ ];
  }
  // optionalAttrs withDefault {
    assertions = [
      {
        assertion = cfg.default != null -> builtins.elem cfg.default cfg.installed;
        message = ''
          profiles.apps.${name}.default must be included in
          profiles.apps.${name}.installed.

          Selected: ${builtins.toJSON cfg.default}
          Installed: ${builtins.toJSON cfg.installed}
        '';
      }
    ];
  };
}
