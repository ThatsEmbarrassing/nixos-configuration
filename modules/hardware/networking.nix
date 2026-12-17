{ config, ... }: {
  networking.networkmanager.enable = true;

  boot = {
    extraModulePackages = [ config.boot.kernelPackages.r8125 ];
    kernelModules = [ "r8125" ];
    blacklistedKernelModules = [ "r8169" ];
  };
}
