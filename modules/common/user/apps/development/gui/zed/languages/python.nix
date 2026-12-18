{ pkgs, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      basedpyright
      ruff
    ];

    userSettings = {
      lsp = {
        basedpyright = {
          binary = {
            path = "${pkgs.basedpyright}/bin/basedpyright-langserver";
            arguments = [ "--stdio" ];
          };

          settings.basedpyright.analysis = {
            diagnosticMode = "workspace";
            autoImportCompletions = true;
            useLibraryCodeForTypes = true;
          };
        };

        ruff = {
          binary = {
            path = "${pkgs.ruff}/bin/ruff";
            arguments = [ "server" ];
          };

          initialization_options.settings = {
            organizeImports = true;
            fixAll = true;
          };
        };
      };

      languages.Python = {
        tab_size = 4;
        hard_tabs = false;

        language_servers = [
          "basedpyright"
          "ruff"
        ];

        formatter.language_server.name = "ruff";

        code_actions_on_format = {
          "source.fixAll.ruff" = true;
          "source.organizeImports.ruff" = true;
        };
      };
    };
  };
}
