_: {
  programs.zed-editor.userSettings = {
    sticky_scroll.enabled = true;

    diagnostics.inline = {
      enabled = true;
      update_debounce_ms = 250;
      padding = 4;
      max_severity = "warning";
    };

    indent_guides = {
      enabled = true;
      line_width = 1;
      active_line_width = 2;
      coloring = "indent_aware";
      background_coloring = "disabled";
    };

    preferred_line_length = 100;
    show_wrap_guides = true;
    wrap_guides = [ 100 ];

    inline_code_actions = true;

    tab_size = 2;
    relative_line_numbers = "enabled";

    minimap.show = "never";
    scrollbar.show = "auto";
    show_whitespaces = "none";

    always_treat_brackets_as_autoclosed = true;

    format_on_save = "on";
    autosave = "on_focus_change";

    cursor_shape = "bar";
    cursor_blink = false;

    rounded_selection = true;
  };
}
