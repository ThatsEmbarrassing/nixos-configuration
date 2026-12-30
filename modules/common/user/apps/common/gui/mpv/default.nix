{
  config,
  lib,
  pkgs,
  hostProfiles,
  ...
}:
let
  cfg = config.profiles.apps;

  mpv = {
    audioCfg = cfg.audioPlayers.mpv;
    videoCfg = cfg.videoPlayers.mpv;
  };

  isInstalled = mpv.audioCfg.enable || mpv.videoCfg.enable;
  hasGui = hostProfiles.profiles.gui.enable;
in
{
  imports = [
    ./options
    ./xdg.nix
  ];

  config = lib.mkIf isInstalled {
    programs.mpv = {
      enable = true;

      scripts = lib.optionals hasGui (
        with pkgs.mpvScripts;
        [
          uosc
          thumbfast
          mpris
        ]
      );

      config = lib.mkMerge [
        {
          save-position-on-quit = true;

          slang = "ru,en";
          alang = "ru,en,ja";
        }

        (lib.mkIf hasGui {
          profile = "high-quality";
          vo = "gpu-next";
          hwdec = "auto";

          osc = false;
          osd-bar = false;
          border = false;
        })

        (lib.mkIf (!hasGui) {
          vid = "no";
          audio-display = "no";
          force-window = false;
        })
      ];

      bindings = lib.mkMerge [
        {
          h = "seek -5";
          l = "seek 5";
          H = "seek -30";
          L = "seek 30";
        }

        (lib.mkIf hasGui {
          WHEEL_UP = "add volume 2";
          WHEEL_DOWN = "add volume -2";
        })
      ];
    };
  };
}
