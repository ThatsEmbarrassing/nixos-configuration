{ lib, pkgs, ... }: {
  options.profiles.boot.loader = lib.mkOption {
    type = lib.types.nullOr (lib.types.enum [ "systemd-boot" ]);
  };

  config.boot = {
    kernelParams = [
      "video=DP-1:2560x1440@60"

      "quiet"
      "splash"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "udev.log_priority=3"
      "rd.udev.log_priority=3"
      "vt.global_cursor_default=0"
    ];

    consoleLogLevel = 3;

    plymouth = {
      enable = true;
      theme = "rings";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override {
          selected_themes = [ "rings" ];
        })
      ];
    };

    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        consoleMode = "max";
        enable = true;
        configurationLimit = 10;

        edk2-uefi-shell.enable = true;

        windows."10" = {
          title = "Windows 10";
          efiDeviceHandle = "HD1b";
        };
      };
    };
  };
}
