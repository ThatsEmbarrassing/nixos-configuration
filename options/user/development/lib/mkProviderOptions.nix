{
  agent,
  name,
  models,
}:
{ lib, ... }:
let
  inherit (lib) mkOption types;

  modelIds = map (model: "${name}/${model}") models;
in
{
  options.profiles.development.agents.${agent} = {
    providers = mkOption {
      type = types.listOf (types.enum [ name ]);
    };

    model = mkOption {
      type = types.nullOr (types.enum modelIds);
    };
  };
}
