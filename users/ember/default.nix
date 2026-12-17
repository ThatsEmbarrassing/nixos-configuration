{ inputs, root, ... }:
let
  modules = "${root}/modules";
in
{
  imports = [
    inputs.sops-nix.homeManagerModules.sops
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    inputs.cava-bg.homeManagerModules.cava-bg
    inputs.stylix.homeModules.stylix
    inputs.cosmic-manager.homeManagerModules.cosmic-manager

    "${modules}/common/user"
  ];

  config.profiles = {
    common.gui.enable = true;

    development = {
      gui.enable = true;
      tui.enable = true;
      cli = {
        enable = true;
        node.enable = true;
      };
    };

    shell.enable = true;
  };
}
