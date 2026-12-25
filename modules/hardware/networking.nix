{ config, ... }: {
  networking = {
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];

    networkmanager = {
      enable = true;

      dns = "systemd-resolved";
    };
  };

  boot = {
    extraModulePackages = [ config.boot.kernelPackages.r8125 ];
    kernelModules = [ "r8125" ];
    blacklistedKernelModules = [ "r8169" ];
  };
}
