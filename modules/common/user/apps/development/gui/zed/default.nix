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

    ./agent.nix
  ];

  programs.zed-editor = {
    inherit (cfg) enable;

    defaultEditor = true;

    userSettings = {
      diff_view_style = "unified";
      proxy = "";
      semantic_tokens = "off";
      show_whitespaces = "none";
      always_treat_brackets_as_autoclosed = true;
      disable_ai = true;
      format_on_save = "on";
      tab_size = 2;
      inline_code_actions = false;
      relative_line_numbers = "enabled";
      scroll_beyond_last_line = "one_page";
      autosave = "on_focus_change";

      minimap.show = "never";
      scrollbar.show = "auto";

      session.trust_all_worktrees = true;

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
