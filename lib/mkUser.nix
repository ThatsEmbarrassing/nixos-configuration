{
  inputs,
  overlays,
  root,
}:
username: host:
{ system, stateVersion }:
let
  pkgsFor = import ./pkgsFor.nix;
  callOverlay = import ./callOverlay.nix {
    inherit
      inputs
      root
      system
      unstable
      ;
  };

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

    hostProfiles.profiles = {
      inherit (host.config.profiles)
        gui
        ai
        containers
        boot
        ;
      shell = { inherit (host.config.profiles.shell) installed default; };
      network = { inherit (host.config.profiles.network) zapret; };
    };
  };

  modules = [
    "${root}/options/user"

    {
      nixpkgs.overlays = map callOverlay overlays;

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
