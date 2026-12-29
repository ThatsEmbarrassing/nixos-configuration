{ lib, pkgs, ... }: {
  options.profiles.shell = {
    installed = lib.mkOption {
      type = lib.types.listOf (lib.types.enum [ "zsh" ]);
    };
    default = lib.mkOption {
      type = lib.types.enum [ "zsh" ];
    };
  };

  config.environment.shells = with pkgs; [ zsh ];

  config.programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };
}
