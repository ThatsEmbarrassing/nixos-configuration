{ config, ... }:
let
  cfg = config.profiles.shell;
in
{
  programs.kitty = {
    inherit (cfg) enable;

    settings = {
      confirm_os_window_close = 0;
      hide_window_decorations = "yes";
      remember_window_size = "no";
    };
  };
}
