{ pkgs, lib, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      vtsls
      vscode-langservers-extracted
      prettier
    ];

    userSettings = {
      file_scan_exclusions = [
        "**/node_modules"
        "**/.next"
        "**/.turbo"
        "**/dist"
        "**/coverage"
      ];

      lsp = {
        vtsls = {
          enable_lsp_tasks = true;

          settings = {
            vtsls.autoUseWorkspaceTsdk = true;

            typescript = {
              updateImportsOnFileMove.enabled = "always";
              importModuleSpecifier = "non-relative";
            };

            javascript.updateImportOnFileMove.enabled = "always";
          };
        };

        eslint.settings.workingDirectories = [ { mode = "auto"; } ];
      };

      languages = lib.genAttrs [ "TypeScript" "JavaScript" "TSX" ] (_: {
        semantic_tokens = "combined";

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
      });
    };
  };
}
