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
