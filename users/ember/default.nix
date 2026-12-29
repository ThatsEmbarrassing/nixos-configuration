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
    desktop.enable = true;
    shell.enable = true;
    monitoring.tools = [
      "btop"
      "fastfetch"
    ];

    common.gui.enable = true;

    dev = {
      gui.enable = true;
      tui.enable = true;
      cli.enable = true;

      runtimes.node = {
        enable = true;

        deps.prisma.enable = false;
      };
    };
  };
}
