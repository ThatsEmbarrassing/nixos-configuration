{
  config,
  lib,
  hostProfiles,
  root,
  ...
}:
let
  inherit (lib) mkOption types;

  cfg = config.profiles.apps.editors;

  mkProxyOption = import "${root}/options/user/proxy/lib/mkProxyOption.nix" {
    inherit config lib;
  };

  appName = "zed";
  appType = types.enum [ appName ];

  isInstalled = builtins.elem appName cfg.installed;
  isDefault = cfg.default == appName;

  proxyName = config.profiles.apps.editors.zed.proxy;
  proxyServer = if proxyName != null then config.profiles.proxy.servers.${proxyName} else null;
in
{
  options.profiles.apps.editors = {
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
        description = "Whether Zed is enabled.";
      };

      isDefault = mkOption {
        type = types.bool;
        readOnly = true;
        default = isDefault;
        description = "Whether Zed is the default editor.";
      };

      xdg.mime = {
        entry = mkOption {
          type = types.nonEmptyStr;
          default = "dev.zed.Zed.desktop";
          description = "Desktop entry ID for Zed.";
        };

        types = mkOption {
          type = types.listOf types.nonEmptyStr;
          default = [
            "text/plain"
            "text/markdown"
            "application/json"
          ];
          apply = lib.unique;
          description = "MIME types handled by Zed.";
        };
      };

      proxy = mkProxyOption {
        description = "Proxy server for Zed.";
      };
    };
  };

  config.assertions = [
    {
      assertion = isInstalled -> hostProfiles.profiles.gui.enable;
      message = ''
        profiles.apps.editors.installed = ${builtins.toJSON cfg.installed}
        includes "${appName}", but profiles.gui.enable is
        ${builtins.toJSON hostProfiles.profiles.gui.enable}.

        Zed requires a graphical session.
      '';
    }
    {
      assertion = isInstalled -> (proxyName == null || (proxyServer != null && proxyServer.http != null));
      message = ''
        profiles.apps.editors.zed.proxy = ${builtins.toJSON proxyName}
        selects a proxy server without an HTTP endpoint${
          lib.optionalString (proxyName != null) " (profiles.proxy.servers.${proxyName}.http = null)"
        }.

        Zed requires an HTTP or HTTPS proxy.
      '';
    }
  ];
}
