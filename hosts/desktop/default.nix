#   CPU: Intel Core i5-12400F      GPU: NVIDIA RTX 3060 Ti
#   RAM: 32 GiB                    Network: Realtek RTL8125 2.5GbE
#   SSD: Samsung 870 QVO           DE: COSMIC (Wayland)

{ root, inputs, ... }:
let
  modules = "${root}/modules";
in
{
  imports = [
    inputs.sops-nix.nixosModules.sops

    "${modules}/linux"
    "${modules}/hardware"
    "${modules}/common/system"

    ./hardware-configuration.nix
  ];

  profiles = {
    gui.session = "cosmic";

    shell = {
      installed = [ "zsh" ];
      default = "zsh";
    };

    boot = {
      loader = "systemd-boot";
      mode = "quiet";
      splash.enable = true;
      recovery.enable = true;
    };

    containers = {
      engine = "docker";
      rootless = true;
    };

    ai = {
      backend = "ollama";
      acceleration = "cuda";
      models = [
        "qwen3.5:4b"
        "qwen3:8b"
        "qwen2.5-coder:7b"
        "deepseek-r1:8b"
        "gemma3:4b"
      ];
    };

    network.zapret.strategies = [
      "youtube"
      "discord/tcp"
      "discord/udp"
    ];
  };
}
