{ config, ... }:
let
  inherit (config.xdg) configHome stateHome;
in
{
  programs.zsh = {
    enable = true;

    dotDir = "${configHome}/zsh";
    history = {
      size = 10000;
      save = 10000;

      path = "${stateHome}/zsh/history";
    };
  };
}
