{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.profiles.shell = {
    prompt = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Shell prompt to use.";
    };

    multiplexer = mkOption {
      type = types.nullOr (types.enum [ ]);
      default = null;
      description = "Terminal multiplexer to use.";
    };

    tools = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = "Additional shell utilities to install";
    };
  };
}
