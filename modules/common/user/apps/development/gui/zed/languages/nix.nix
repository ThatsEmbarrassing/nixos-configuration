{ pkgs, ... }: {

  programs.zed-editor = {
    extraPackages = with pkgs; [
      nixd
      nixfmt
      statix
      deadnix
    ];

    extensions = [
      "nix"
    ];

    userSettings = {
      file_scan_exclusions = [
        "**/result"
        "**/result-*"
      ];

      lsp.nixd.settings = {
        formatting.command = [ "nixfmt" ];
      };

      languages.Nix = {
        language_servers = [
          "nixd"
          "!nil"
        ];

        formatter = "language_server";
      };
    };
  };
}
