{
  lib,
  config,
  hostProfiles,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.videoPlayers;

  appName = "mpv";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;
in
{
  options.profiles.apps.videoPlayers = {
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
        description = "Whether MPV is enabled as a video player.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether MPV is the default video player.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "mpv.desktop";
          description = "Desktop entry ID for MPV video playback.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [
            "video/mp4"
            "video/x-matroska"
            "video/matroska"
            "video/webm"
          ];
          apply = lib.unique;
          description = "Video MIME types handled by MPV.";
        };
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.enable;
      message = ''
        profiles.apps.videoPlayers.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.enable is
        ${builtins.toJSON hostProfiles.profiles.gui.enable}.

        The MPV video role requires a graphical session.
      '';
    }
  ];
}
