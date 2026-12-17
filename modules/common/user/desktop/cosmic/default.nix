{ pkgs, ... }: {
  imports = [

    ./config.nix
  ];

  home.packages = [
    pkgs.cosmic-ext-applet-minimon
  ];
}
