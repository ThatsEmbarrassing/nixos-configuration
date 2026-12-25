{
  inputs,
  overlays,
  root,
}:
username:
{ system, stateVersion }:
let
  pkgsFor = import ./pkgsFor.nix;

  pkgs = pkgsFor inputs.nixpkgs system;
  unstable = pkgsFor inputs.nixpkgs-unstable system;

  userConfig = "${root}/users/${username}/default.nix";
in
inputs.home-manager.lib.homeManagerConfiguration {
  inherit pkgs;

  extraSpecialArgs = {
    inherit inputs;
    inherit unstable;
    inherit root;
  };

  modules = [
    {
      nixpkgs = { inherit overlays; };

      home = {
        inherit username;

        stateVersion = inputs.nixpkgs.lib.mkForce stateVersion;

        homeDirectory = "/home/${username}";
        preferXdgDirectories = true;
      };

      programs.home-manager.enable = true;
    }

    userConfig
  ];
}
