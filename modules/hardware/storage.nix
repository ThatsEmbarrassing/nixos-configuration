{ pkgs, ... }: {
  services.fstrim = {
    enable = true;
    interval = "weekly";
  };

  services.smartd = {
    enable = true;
    autodetect = true;
    notifications.systembus-notify.enable = true;
  };

  environment.systemPackages = with pkgs; [
    smartmontools
    iotop
    sysstat
  ];
}
