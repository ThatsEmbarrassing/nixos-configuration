{ lib, ... }:

{
  programs.nh = {
    enable = true;
    flake = lib.mkDefault "/etc/nixos";

    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 7d";
    };
  };

  environment.sessionVariables = {
    NH_FLAKE = "/etc/nixos";
  };
}
