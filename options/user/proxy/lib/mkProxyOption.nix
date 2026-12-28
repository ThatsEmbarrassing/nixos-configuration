{ config, lib }:

{
  description,
  default ? config.profiles.proxy.default,
}:

let
  inherit (lib) mkOption types;

  cfg = config.profiles.proxy;

  proxy = types.enum (builtins.attrNames cfg.servers);
in
mkOption {
  type = types.nullOr proxy;

  inherit default description;
}
