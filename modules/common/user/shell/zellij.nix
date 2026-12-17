{ config, ... }:
let
  cfg = config.profiles.shell;
in
{
  programs.zellij = {
    inherit (cfg) enable;

    exitShellOnExit = false;

    settings = {
      theme = "dracula";
    };
  };
}
