{ config, ... }:
let
  cfg = config.profiles.development.cli;
in
{
  programs.direnv = {
    inherit (cfg) enable;

    silent = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;

    config = {
      global = {
        load_dotenv = true;
        hide_env_diff = true;
      };
    };
  };
}
