{ pkgs, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      vtsls
      vscode-langservers-extracted
      prettier
    ];

    userSettings = {
      lsp = {
        vtsls = {
          enable_lsp_tasks = true;
          settings.typescript = {
            updateImportsOnFileMove = {
              enabled = "always";
            };
            tsdk = "node_modules/typescript/lib";
          };

          setting.javascript.updateImportsOnFileMove = {
            enabled = "always";
          };
        };

        eslint.settings.workingDirectories = [ { mode = "auto"; } ];
      };

      languages.TypeScript = {
        language_servers = [
          "vtsls"
          "eslint"
          "..."
        ];

        formatter.external = {
          command = "prettier";
          arguments = [
            "--stdint-filepath"
            "{buffer_path}"
          ];
        };

        code_actions_on_format = {
          "source.fixall.eslint" = true;
        };
      };

      languages.TSX = {
        language_servers = [
          "vtsls"
          "eslint"
          "..."
        ];
        formatter.external = {
          command = "prettier";
          arguments = [
            "--stdin-filepath"
            "{buffer_path}"
          ];
        };

        code_actions_on_format = {
          "source.fixAll.eslint" = true;
        };
      };
    };
  };
}
