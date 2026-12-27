{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.shell;
in
{
  options.profiles.shell = {
    installed = mkOption {
      type = types.listOf (types.enum [ "bash" ]);
      default = [ ];
      apply = shells: lib.unique ([ "bash" ] ++ shells);
      description = "Shell environments to install.";
    };

    default = mkOption {
      type = types.enum [ "bash" ];
      default = "bash";
      description = "Default shell environment";
    };
  };

  config.assertions = [
    {
      assertion = builtins.elem cfg.default cfg.installed;
      message = "Default shell environment must be installed.";
    }
  ];
}
