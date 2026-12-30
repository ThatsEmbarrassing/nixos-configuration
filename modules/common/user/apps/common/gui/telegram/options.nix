{
  config,
  lib,
  hostProfiles,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.messengers;

  appName = "telegram";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
in
{
  options.profiles.apps.messengers = {
    installed = mkOption {
      type = types.listOf appType;
    };

    ${appName} = {
      enable = mkOption {
        type = types.bool;
        readOnly = true;
        default = isInstalled;
        description = "Whether Telegram is enabled.";
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.enable;
      message = ''
        profiles.apps.messengers.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.enable is
        ${builtins.toJSON hostProfiles.profiles.gui.enable}.

        Telegram requires a graphical session.
      '';
    }
  ];
}
