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
}
