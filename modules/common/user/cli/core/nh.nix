{ config, ... }:
let
  inherit (config.xdg) configHome;
in
{
  programs.nh.flake = "${configHome}/nixos";

  home.sessionVariables = {
    NH_FLAKE = "${configHome}/nixos";
  };
}
