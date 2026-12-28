{ lib, pkgs, ... }:
let
  inherit (lib)
    mkEnableOption
    mkOption
    mkPackageOption
    types
    ;
in
{
  options.profiles.development.runtimes.python = {
    mode = mkOption {
      type = types.enum [
        "off"
        "user"
        "project"
      ];

      default = "off";
      description = "Python runtime provisioning mode.";
    };

    package = mkPackageOption pkgs "python3" { };

    uv.enable = mkEnableOption "uv Python package manager";
  };
}
