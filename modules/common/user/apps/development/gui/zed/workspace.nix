{ lib, ... }: {
  programs.zed-editor.userSettings = {
    file_scan_exclusions = lib.mkBefore [
      "..."
      "**/.direnv"
    ];

    scan_symlinks = "expanded";
    load_direnv = "shell_hook";

    session.trust_all_worktrees = false;

    active_pane_modifiers.border_size = 1.0;

    tabs = {
      file_icons = true;
      git_status = false;
      show_close_button = "hover";
      show_diagnostics = "errors";
    };

    tab_bar = {
      show = true;
      show_nav_history_buttons = false;
      show_tab_bar_buttons = false;
    };
  };
}
