{ config, lib, ... }:
let
  inherit (config.xdg) cacheHome dataHome;

  cfg = config.profiles.dev.runtimes.node;

  globalStorage = "${dataHome}/${cfg.npm.prefix}";
  cacheStorage = "${cacheHome}/${cfg.npm.prefix}";
in
{
  programs.npm = {
    inherit (cfg) enable package;

    settings = {
      save-exact = true;
      fund = false;
      update-notifier = false;
      progress = true;
      init-license = "MIT";
      min-release-age = cfg.npm.minReleaseDays;
      prefix = globalStorage;
      cache = cacheStorage;
    };
  };

  home.sessionPath = lib.mkIf cfg.enable [
    "${globalStorage}/bin"
  ];
}
