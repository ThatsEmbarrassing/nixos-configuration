{
  config,
  lib,
  unstable,
  root,
  ...
}:
let
  cfg = config.profiles.development.tui;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = with unstable; [
      lazysql
    ];

    sops = {
      secrets."lazysql_databases" = {
        sopsFile = "${root}/secrets/lazysql.toml";
        format = "binary";
      };

      templates."lazysql-config.toml" = {
        path = "${config.xdg.configHome}/lazysql/config.toml";
        mode = "0600";
        content = ''
          [theme]
          Preset = "dracula"

          ${config.sops.placeholder."lazysql_databases"}
        '';
      };
    };
  };
}
