{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.fileManagers;

  appName = "cosmic-files";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;
in
{
  options.profiles.apps.fileManagers = {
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
        description = "Whether COSMIC Files is enabled.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether COSMIC Files is the default file manager.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "com.system76.CosmicFiles.desktop";
          description = "Desktop entry ID for COSMIC Files.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [ "inode/directory" ];
          apply = lib.unique;
          description = "MIME types handled by COSMIC Files.";
        };
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.session == "cosmic";
      message = ''
        profiles.apps.fileManagers.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.session is
        ${builtins.toJSON hostProfiles.profiles.gui.session}.

        COSMIC Files requires profiles.gui.session = "cosmic".
      '';
    }
  ];
}
