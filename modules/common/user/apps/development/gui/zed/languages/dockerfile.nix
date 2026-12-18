{ pkgs, ... }: {
  programs.zed-editor = {
    extensions = [
      "dockerfile"
    ];

    extraPackages = with pkgs; [
      dockerfile-language-server
      docker-language-server
    ];

    userSettings = {
      lsp = {
        dockerfile-language-server.binary = {
          path = "${pkgs.dockerfile-language-server}/bin/docker-langserver";
          arguments = [ "--stdio" ];
        };

        docker-language-server.binary = {
          path = "${pkgs.docker-language-server}/bin/docker-language-server";
          arguments = [
            "start"
            "--stdio"
          ];
        };
      };

      languages.Dockerfile = {
        tab_size = 4;
        hard_tabs = false;

        language_servers = [
          "dockerfile-language-server"
          "docker-language-server"
        ];

        file_types.Dockerfile = [
          "Dockerfile"
          "Dockerfile.*"
          "*.Dockerfile"
          "Containerfile"
          "Containerfile.*"
        ];
      };
    };
  };
}
