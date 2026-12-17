{ config, lib, ... }:
let
  inherit (config.xdg) cacheHome dataHome;

  cfg = config.profiles.development.cli;

  globalStorage = "${dataHome}/${cfg.node.prefix}";
  cacheStorage = "${cacheHome}/${cfg.node.prefix}";
in
{
  programs.npm = {
    inherit (cfg.node) package;

    enable = cfg.enable && cfg.node.enable;

    settings = {
      save-exact = true;
      fund = false;
      update-notifier = false;
      progress = true;
      init-license = "MIT";
      min-release-age = cfg.node.minReleaseDays;
      prefix = globalStorage;
      cache = cacheStorage;
    };
  };

  home.sessionPath = lib.mkIf (cfg.enable && cfg.node.enable) [
    "${globalStorage}/bin"
  ];
}
