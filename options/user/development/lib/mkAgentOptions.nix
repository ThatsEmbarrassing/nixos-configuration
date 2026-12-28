{
  name,
}:
{ config, lib, ... }:
let
  inherit (lib) mkOption types;

  agents = config.profiles.development.agents;
  cfg = agents.${name};
in
{
  options.profiles.development.agents = {
    installed = mkOption {
      type = types.listOf (types.enum [ name ]);
    };

    ${name} = {
      enable = mkOption {
        type = types.bool;
        readOnly = true;
        description = "Whether ${name} is enabled.";
      };

      providers = mkOption {
        type = types.listOf (types.enum [ ]);
        default = [ ];
        apply = lib.unique;
        description = "Model providers available to ${name}.";
      };

      model = mkOption {
        type = types.nullOr (types.enum [ ]);
        default = null;
        description = "Default model for ${name}.";
      };
    };
  };

  config = {
    profiles.development.agents.${name}.enable = builtins.elem name agents.installed;

    assertions = [
      {
        assertion =
          cfg.model != null -> builtins.elem (builtins.head (lib.splitString "/" cfg.model)) cfg.providers;

        message = ''
          profiles.development.agents.${name}.model must belong to
          an enabled provider.

          Selected: ${builtins.toJSON cfg.model}
          Providers: ${builtins.toJSON cfg.providers}
        '';
      }
    ];
  };
}
