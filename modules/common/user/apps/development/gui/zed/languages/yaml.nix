{ pkgs, ... }: {
  programs.zed-editor = {
    extraPackages = with pkgs; [
      yaml-language-server
      prettier
    ];

    userSettings = {
      lsp.yaml-language-server = {
        binary = {
          path = "${pkgs.yaml-language-server}/bin/yaml-language-server";
          arguments = [ "--stdio" ];
        };

        settings.yaml = {
          validate = true;
          hover = true;
          completion = true;
          keyOrdering = false;

          schemaStore = {
            enable = true;
            url = "https://www.schemastore.org/api/json/catalog.json";
          };
        };

        languages.YAML = {
          tab_size = 2;
          hard_tabs = false;

          language_servers = [ "yaml-language-server" ];

          formatter.external = {
            command = "${pkgs.prettier}/bin/prettier";
            arguments = [
              "--stdin-filepath"
              "{buffer_path}"
            ];
          };
        };
      };
    };
  };
}
