{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.monitoring;
in
{
  options.profiles.monitoring = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether any monitoring tools are enabled.";
    };

    tools = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = "Monitoring and diagnostic tools to install.";
    };
  };

  config.profiles.monitoring.enable = cfg.tools != [ ];
}
