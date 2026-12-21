{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.desktop;
in
{
  imports = [
    ./parallax

    ./audio.nix
    ./colors.nix
    ./display.nix
    ./general.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.cava-bg = {
      enable = true;

      settings = {
        xray.enabled = false;
        performance.idle_mode.enabled = false;

        wallpaper = {
          auto_detect_wallpaper = false;
          sync_interval_seconds = 3600.0;
        };
      };

      systemd = {
        memoryMax = "500M";
      };

    };

    systemd.user.services.cava-bg.Service = {
      Environment = [ "RUST_LOG=error" ];
      ExecStartPre = [
        "${pkgs.coreutils}/bin/sleep 2"
        "-${pkgs.procps}/bin/pkill -STOP -f cosmic-bg"
      ];
      ExecStopPost = "-${pkgs.procps}/bin/pkill -CONT -f cosmic-bg";
    };
  };
}
