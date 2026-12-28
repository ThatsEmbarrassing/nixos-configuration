{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.profiles.development.languages = mkOption {
    type = types.listOf (
      types.enum [
        "nix"
        "typescript"
        "python"
        "shell"
        "yaml"
        "toml"
        "markdown"
        "dockerfile"
        "just"
      ]
    );
    default = [ ];
    apply = lib.unique;
    description = "Languages for which development support is enabled.";
  };
}
