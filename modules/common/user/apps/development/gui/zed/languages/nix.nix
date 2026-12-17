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
        nixpkgs.expr = "import <nixpkgs> {}";
        formatting.command = [ "nixfmt" ];
      };

      languages.Nix = {
        language_servers = [
          "nixd"
          "!nil"
        ];

        formatter.external.command = "nixfmt";
      };
    };
  };
}
