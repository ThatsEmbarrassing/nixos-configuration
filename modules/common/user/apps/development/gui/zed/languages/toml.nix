{ pkgs, ... }: {
  programs.zed-editor = {
    extensions = [
      "toml"
      "tombi"
    ];

    extraPackages = with pkgs; [ tombi ];

    userSettings = {
      lsp.tombi.binary = {
        path = "${pkgs.tombi}/bin/tombi";
        arguments = [
          "lsp"
        ];
      };

      languages.TOML = {
        enable_language_server = true;

        tab_size = 2;
        hard_tabs = false;

        language_servers = [ "tombi" ];

        formatter.language_server.name = "tombi";
      };
    };
  };
}
