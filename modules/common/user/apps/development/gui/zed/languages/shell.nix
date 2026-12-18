{ pkgs, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      bash-language-server
      shellcheck
      shfmt
    ];

    userSettings = {
      lsp.bash.language-server = {
        binary = {
          path = "${pkgs.bash-language-server}/bin/bash-language-server";
          arguments = [ "start" ];
        };

        settings.bashIde = {
          shellcheckPath = "${pkgs.shellcheck}/bin/shellcheck";
          smfmt.path = "${pkgs.shfmt}/bin/shfmt";
        };
      };

      languages."Shell Script" = {
        tab_size = 2;
        hard_tabs = false;

        language_servers = [
          "bash-language-server"
        ];

        formatter.external = {
          command = "${pkgs.shfmt}/bin/shfmt";
          arguments = [
            "--filename"
            "{buffer_path}"
            "--indent"
            "2"
            "--case-indent"
            "--binary-next-line"
          ];
        };
      };
    };
  };
}
