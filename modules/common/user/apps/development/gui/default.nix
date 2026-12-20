{ lib, ... }: {
  options.profiles.dev.gui.enable = lib.mkEnableOption "development gui apps";

  imports = [
    ./zed
  ];

}
