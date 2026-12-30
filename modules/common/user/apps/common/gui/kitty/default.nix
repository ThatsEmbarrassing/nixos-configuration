{ config, unstable, ... }:
let
  cfg = config.profiles.apps.terminals.kitty;
in
{
  imports = [
    ./options.nix
    ./xdg.nix
  ];

  programs.kitty = {
    inherit (cfg) enable;

    package = unstable.kitty;

    settings = {
      confirm_os_window_close = 0;
      background_blur = 1;
      hide_window_decorations = "yes";
      dynamic_background_opacity = "yes";
      remember_window_size = "no";
    };
  };
}
