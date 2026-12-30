{ config, lib, ... }:
let
  cfg = config.profiles.apps.browsers.vivaldi;

  proxy = if cfg.proxy != null then config.profiles.proxy.servers.${cfg.proxy} else null;
in
{
  imports = [
    ./options.nix
    ./xdg.nix
  ];

  programs.vivaldi = lib.mkIf cfg.enable {
    enable = true;

    commandLineArgs = lib.optionals (proxy != null) (
      map lib.escapeShellArg (
        [ "--proxy-server=${proxy.url}" ]
        ++ lib.optional (
          proxy.excludes != [ ]
        ) "--proxy-bypass-list=${lib.concatStringsSep ";" proxy.excludes}"
      )
    );
  };
}
