{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.dev.tui;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      lazydocker
    ];

    home.sessionVariables = {
      DOCKER_HOST = "unix://$XDG_RUNTIME_DIR/docker.sock";
    };
  };
}
