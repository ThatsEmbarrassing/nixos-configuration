{
  inputs,
  overlays,
  nixpkgs,
  root,
}:
hostname:
{
  system,
  stateVersion,
}:
let
  hostConfig = "${root}/hosts/${hostname}/default.nix";
in
nixpkgs.lib.nixosSystem {
  inherit system;

  specialArgs = { inherit inputs root; };

  modules = [
    {
      nixpkgs.overlays = overlays;
      nixpkgs.config.allowUnfree = true;

      system.stateVersion = nixpkgs.lib.mkForce stateVersion;

      networking.hostName = nixpkgs.lib.mkForce hostname;

      environment.sessionVariables = {
        HOSTNAME = hostname;
      };
    }

    hostConfig
  ];
}
