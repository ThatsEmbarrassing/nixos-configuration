{ pkgs, ... }: {
  programs.zed-editor = {
    extensions = [
      "marksman"
      "markdownlint"
    ];

    extraPackages = with pkgs; [
      marksman
      markdownlint-cli2
      prettier
    ];

    userSettings = {
      lsp.marksman.binary = {
        path = "${pkgs.marksman}/bin/marksman";
        arguments = [ "server" ];
      };

      languages.Markdown = {
        tab_size = 2;
        hard_tabs = false;

        language_servers = [
          "marksman"
          "markdownlint"
        ];

        formatter.external = {
          command = "${pkgs.prettier}/bin/prettier";
          arguments = [
            "--stdin-filepath"
            "{buffer_path}"
          ];
        };

        soft_wrap = "editor_width";
        preffered_line_length = 100;
        show_wrap_guides = false;

        remove_trailing_whitespace_on_save = false;
      };
    };
  };
}
