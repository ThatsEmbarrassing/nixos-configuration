_: {

  programs.zed-editor.userSettings = {
    git = {
      git_gutter = "tracked_files";

      inline_blame = {
        enabled = true;
        delay_ms = 500;
        location = "status_bar";
      };
    };

    diff_view_style = "split";
  };
}
