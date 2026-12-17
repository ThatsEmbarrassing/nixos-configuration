{
  inputs,
  home-manager,
  nixpkgs,
  nixpkgs-unstable,
  root,
}:
username:
{ system, stateVersion }:
let
  pkgsFor =
    source:
    import source {
      inherit system;
      config.allowUnfree = true;
    };

  pkgs = pkgsFor nixpkgs;
  unstable = pkgsFor nixpkgs-unstable;

  userConfig = "${root}/users/${username}/default.nix";
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;

  extraSpecialArgs = {
    inherit inputs;
    inherit unstable;
    inherit root;
  };

  modules = [
    {
      home = {
        inherit username;

        stateVersion = nixpkgs.lib.mkForce stateVersion;

        homeDirectory = "/home/${username}";
        preferXdgDirectories = true;
      };

      programs.home-manager.enable = true;
    }

    userConfig
  ];
}
