{ pkgs, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      just
      just-lsp
    ];

    extensions = [
      "just"
    ];

    userSettings.languages.Just = {
      language_servers = [
        "just-lsp"
      ];

      formatter = "language_server";

      tab_size = 4;
      hard_tabs = false;
      auto_indent = false;
    };
  };
}
