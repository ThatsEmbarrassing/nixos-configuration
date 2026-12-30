{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  mkProxyOption = import ./lib/mkProxyOption.nix {
    inherit config lib;
  };
in
{
  options.profiles.proxy = {
    servers = mkOption {
      type = types.attrsOf (types.submodule ./server.nix);
      default = { };
      description = "Named proxy server configurations.";
    };

    default = mkProxyOption {
      default = null;

      description = ''
        Default proxy server inherited by applications
        and environment variables.
      '';
    };

    environment = mkProxyOption {
      default = null;

      description = ''
        Proxy server used for environment variables.
        Set to null to disable proxy environment configuration.
      '';
    };
  };
}
