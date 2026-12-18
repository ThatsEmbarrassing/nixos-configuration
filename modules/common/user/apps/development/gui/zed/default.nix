{ config, ... }:
let
  cfg = config.profiles.development.gui;
in
{
  imports = [
    ./languages
    ./panels

    ./theme.nix
    ./icon-theme.nix

    ./hints.nix
    ./fonts.nix
    ./editor.nix
    ./workspace.nix

    ./agent.nix
  ];

  programs.zed-editor = {
    inherit (cfg) enable;

    defaultEditor = true;

    userSettings = {
      diff_view_style = "unified";
      proxy = "";
      semantic_tokens = "off";

      disable_ai = true;

      scroll_beyond_last_line = "one_page";

      gutter = {
        min_line_number_digits = 2;
        line_numbers = true;
      };

      telemetry = {
        diagnostics = false;
        metrics = false;
      };
    };
  };
}
