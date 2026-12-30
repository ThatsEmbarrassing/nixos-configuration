{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.common;

  appName = "obsidian";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
in
{
  options.profiles.apps.common = {
    installed = mkOption {
      type = types.listOf appType;
    };

    ${appName} = {
      enable = mkOption {
        type = types.bool;
        readOnly = true;
        default = isInstalled;
        description = "Whether Obsidian is enabled.";
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.enable;
      message = ''
        profiles.apps.common.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.enable is
        ${builtins.toJSON hostProfiles.profiles.gui.enable}.

        Obsidian requires a graphical session.
      '';
    }
  ];
}
