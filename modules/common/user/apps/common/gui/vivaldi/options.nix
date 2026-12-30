{
  lib,
  config,
  hostProfiles,
  root,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.browsers;

  mkProxyOption = import "${root}/options/user/proxy/lib/mkProxyOption.nix" {
    inherit config lib;
  };

  appName = "vivaldi";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;
in
{
  options.profiles.apps.browsers = {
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
        description = "Whether Vivaldi is enabled.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether Vivaldi is the default browser.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "vivaldi-stable.desktop";
          description = "Desktop entry ID for Vivaldi.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [
            "text/html"
            "x-scheme-handler/http"
            "x-scheme-handler/https"
          ];
          apply = lib.unique;
          description = "MIME types handled by Vivaldi.";
        };
      };

      proxy = mkProxyOption {
        description = "Proxy server for Vivaldi.";
        default = cfg.proxy;
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.enable;
      message = ''
        profiles.apps.browsers.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.enable is
        ${builtins.toJSON hostProfiles.profiles.gui.enable}.

        Vivaldi requires a graphical session.
      '';
    }
  ];
}
