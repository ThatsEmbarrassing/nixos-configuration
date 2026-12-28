{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.containers;
in
{
  options.profiles.containers = {
    enable = mkOption {
      type = types.bool;
      default = cfg.engine != null;
      readOnly = true;
      description = "Whether containerisation is enabled.";
    };

    engine = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Container engine to use.";
    };

    rootless = mkOption {
      type = types.bool;
      default = true;
      description = "Whether to run the container engine in rootless mode.";
    };
  };
}
