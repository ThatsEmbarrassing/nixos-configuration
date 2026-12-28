{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.profiles.development.tools = mkOption {
    type = types.listOf (types.enum [ ]);
    default = [ ];
    apply = lib.unique;
    description = "Development tools to install.";
  };
}
