{
  inputs,
  overlays,
  root,
}:
hostname:
{
  system,
  stateVersion,
}:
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

  unstable = pkgsFor inputs.nixpkgs-unstable system;

  hostConfig = "${root}/hosts/${hostname}/default.nix";
in
inputs.nixpkgs.lib.nixosSystem {
  inherit system;

  specialArgs = { inherit inputs root unstable; };

  modules = [
    "${root}/options/shared"
    "${root}/options/system"

    {
      nixpkgs = {
        overlays = map callOverlay overlays;
        config.allowUnfree = true;
      };

      system.stateVersion = inputs.nixpkgs.lib.mkForce stateVersion;

      networking.hostName = inputs.nixpkgs.lib.mkForce hostname;

      environment.sessionVariables = {
        HOSTNAME = hostname;
      };
    }

    hostConfig
  ];
}
