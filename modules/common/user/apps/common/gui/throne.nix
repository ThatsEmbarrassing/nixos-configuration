{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.common.gui;
in
{
  config = lib.mkIf cfg.enable {
    home = {
      packages = with pkgs; [ throne ];

      sessionVariables = {
        all_proxy = "socks5://127.0.0.1:2080";
        http_proxy = "http://127.0.0.1:2080";
        https_proxy = "http://127.0.0.1:2080";
        no_proxy = "localhost,127.0.0.1,::1";
      };
    };
  };
}
