{ lib, config, ... }:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.audioPlayers;

  appName = "mpv";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;
in
{
  options.profiles.apps.audioPlayers = {
    installed = mkOption {
      type = types.listOf appType;
    };

    default = mkOption {
      type = types.nullOr appType;
    };

    ${appName} = {
      enable = mkOption {
        type = types.bool;
        readOnly = true;
        default = isInstalled;
        description = "Whether MPV is enabled as an audio player.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether MPV is the default audio player.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "mpv.desktop";
          description = "Desktop entry ID for MPV audio playback.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [
            "audio/mpeg"
            "audio/flac"
            "audio/ogg"
            "audio/wav"
            "audio/x-wav"
            "audio/mp4"
            "audio/aac"
            "audio/opus"
          ];
          apply = lib.unique;
          description = "Audio MIME types handled by MPV.";
        };
      };
    };
  };
}
