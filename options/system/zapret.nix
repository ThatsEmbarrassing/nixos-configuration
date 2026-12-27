{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.network.zapret;
in
{
  options.profiles.network.zapret = {
    enable = mkOption {
      type = types.bool;
      readOnly = true;
      description = "Whether zapret is enabled.";
    };

    strategies = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = ''
        Zapret strategies for DPI bypass.
        An empty list disables the service.
      '';
    };
  };

  config.profiles.network.zapret.enable = cfg.strategies != [ ];
}
