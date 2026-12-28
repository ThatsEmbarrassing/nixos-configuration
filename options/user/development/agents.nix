{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.profiles.development.agents = {
    installed = mkOption {
      type = types.listOf (types.enum [ ]);
      default = [ ];
      apply = lib.unique;
      description = "AI coding agents to install.";
    };
  };
}
