{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.terminals;

  appName = "cosmic-terminal";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;
in
{
  options.profiles.apps.terminals = {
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
        description = "Whether COSMIC Terminal is enabled.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether COSMIC Terminal is the default terminal.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "com.system76.CosmicTerm.desktop";
          description = "Desktop entry ID for COSMIC Terminal.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [
            "x-scheme-handler/terminal"
            "application/x-terminal-emulator"
          ];
          apply = lib.unique;
          description = "MIME types handled by COSMIC Terminal.";
        };
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.session == "cosmic";
      message = ''
        profiles.apps.terminals.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.session is
        ${builtins.toJSON hostProfiles.profiles.gui.session}.

        COSMIC Terminal requires profiles.gui.session = "cosmic".
      '';
    }
  ];
}
