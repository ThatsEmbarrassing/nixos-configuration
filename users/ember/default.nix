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
    apps = {
      common.installed = [
        "throne"
        "obsidian"
      ];

      messengers.installed = [
        "discord"
        "telegram"
      ];

      browsers = {
        installed = [ "vivaldi" ];
        default = "vivaldi";
      };

      editors = {
        installed = [ "zed" ];
        default = "zed";

        zed.proxy = null;
      };

      terminals = {
        installed = [
          "kitty"
          "cosmic-terminal"
        ];
        default = "kitty";
      };

      fileManagers = {
        installed = [ "cosmic-files" ];
        default = "cosmic-files";
      };

      audioPlayers = {
        installed = [ "mpv" ];
        default = "mpv";
      };

      videoPlayers = {
        installed = [ "mpv" ];
        default = "mpv";
      };
    };

    proxy = {
      servers.local = {
        host = "127.0.0.1";
        port = 2080;
        protocol = "mixed";
      };

      default = "local";
    };

    shell.enable = true;
    monitoring.tools = [
      "btop"
      "fastfetch"
    ];

    dev = {
      tui.enable = true;
      cli.enable = true;

      runtimes.node = {
        enable = true;

        deps.prisma.enable = false;
      };
    };
  };
}
