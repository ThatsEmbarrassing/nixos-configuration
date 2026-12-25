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
  };
}
