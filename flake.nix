{
  description = "Ember's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cosmic-manager = {
      url = "github:HeitorAugustoLN/cosmic-manager";
      inputs.nixpkgs.follows = "nixpkgs";

    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.8.0";

    uniclipboard = {
      url = "github:UniClipboard/UniClipboard/v1.6.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cava-bg = {
      url = "github:leriart/cava-bg";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }@inputs:
    let
      root = ./.;

      overlays = [ ];

      mkHost = import ./lib/mkHost.nix {
        inherit
          inputs
          overlays
          nixpkgs
          root
          ;
      };

      mkUser = import ./lib/mkUser.nix {
        inherit
          inputs
          home-manager
          nixpkgs
          nixpkgs-unstable
          root
          ;
      };
    in
    {
      formatter."x86_64-linux" = nixpkgs.legacyPackages."x86_64-linux".nixfmt-tree;

      nixosConfigurations.desktop = mkHost "desktop" {
        system = "x86_64-linux";
        stateVersion = "25.11"; # Do NOT change until you know what you're doing
      };

      homeConfigurations.ember = mkUser "ember" {
        system = "x86_64-linux";
        stateVersion = "25.11"; # Do NOT change until you know what you're doing
      };

      devShells.x86_64-linux.default =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in
        pkgs.mkShell {
          packages = with pkgs; [
            just
            nixfmt
            statix
            deadnix
            nixd
            shellcheck
            shfmt
          ];
        };
    };
}
