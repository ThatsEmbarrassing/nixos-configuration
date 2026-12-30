{
  config,
  lib,
  ...
}:
let
  cfg = config.profiles.apps.messengers.telegram;
in
{
  imports = [
    ./options.nix
  ];

  config = lib.mkIf cfg.enable {
    services.flatpak = {
      packages = [ "org.telegram.desktop" ];

      overrides."org.telegram.desktop" = {
        Context = {
          "filesystems" = [ "/nix/store:ro" ];
          sockets = [
            "!x11"
            "!fallback-x11"
            "wayland"
          ];
        };

        Environment = {
          QT_QPA_PLATFORM = "wayland";
        };
      };
    };
  };
}
